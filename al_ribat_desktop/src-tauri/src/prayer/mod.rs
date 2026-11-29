use chrono::{DateTime, Duration, Local, Utc};
use salah::{Configuration, Coordinates, Madhab, Method, Prayer, PrayerSchedule};
use serde::{Deserialize, Serialize};

use crate::error::AppError;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum PrayerPhase {
    Fajr,
    Dhuhr,
    Asr,
    Maghrib,
    Isha,
}

impl PrayerPhase {
    pub fn arabic_name(self) -> &'static str {
        match self {
            Self::Fajr => "الفجر",
            Self::Dhuhr => "الظهر",
            Self::Asr => "العصر",
            Self::Maghrib => "المغرب",
            Self::Isha => "العشاء",
        }
    }

    pub fn from_str_id(s: &str) -> Self {
        match s.to_lowercase().as_str() {
            "fajr" => Self::Fajr,
            "dhuhr" => Self::Dhuhr,
            "asr" => Self::Asr,
            "maghrib" => Self::Maghrib,
            "isha" => Self::Isha,
            _ => Self::Fajr,
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct PrayerEntry {
    pub phase: PrayerPhase,
    pub arabic_name: String,
    pub timestamp_ms: i64,
    pub formatted_time: String,
    pub span_label: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct PrayerOverview {
    pub city_name: String,
    pub current_phase: PrayerPhase,
    pub current_phase_arabic: String,
    pub next_phase: PrayerPhase,
    pub next_phase_arabic: String,
    pub next_prayer_timestamp_ms: i64,
    pub remaining_seconds: i64,
    pub progress: f64,
    pub span_label: String,
    pub prayers: Vec<PrayerEntry>,
}

fn format_interval(secs: i64) -> String {
    let positive = secs.max(0);
    let hours = positive / 3600;
    let mins = (positive % 3600) / 60;
    if hours > 0 && mins > 0 {
        format!("{hours}س {mins}د")
    } else if hours > 0 {
        format!("{hours}س")
    } else {
        format!("{mins}د")
    }
}

pub fn compute_prayer_overview(
    latitude: f64,
    longitude: f64,
    city_name: &str,
) -> Result<PrayerOverview, AppError> {
    let now_local = Local::now();
    let now_utc: DateTime<Utc> = now_local.with_timezone(&Utc);
    let coords = Coordinates::new(latitude, longitude);
    let params = Configuration::with(Method::Egyptian, Madhab::Shafi);

    let today_date = now_local.date_naive();
    let today = PrayerSchedule::new()
        .on(today_date)
        .for_location(coords)
        .with_configuration(params)
        .calculate()
        .map_err(|e| AppError::Prayer(e.to_string()))?;

    let tomorrow_date = today_date + Duration::days(1);
    let tomorrow = PrayerSchedule::new()
        .on(tomorrow_date)
        .for_location(coords)
        .with_configuration(params)
        .calculate()
        .map_err(|e| AppError::Prayer(e.to_string()))?;

    let times: [(PrayerPhase, DateTime<Utc>); 5] = [
        (PrayerPhase::Fajr, today.time(Prayer::Fajr)),
        (PrayerPhase::Dhuhr, today.time(Prayer::Dhuhr)),
        (PrayerPhase::Asr, today.time(Prayer::Asr)),
        (PrayerPhase::Maghrib, today.time(Prayer::Maghrib)),
        (PrayerPhase::Isha, today.time(Prayer::Isha)),
    ];
    let tomorrow_fajr = tomorrow.time(Prayer::Fajr);

    let mut prayers = Vec::with_capacity(5);
    for idx in 0..5 {
        let (phase, start) = times[idx];
        let end = if idx + 1 < 5 {
            times[idx + 1].1
        } else {
            tomorrow_fajr
        };
        let local_dt = start.with_timezone(&Local);
        let span_secs = (end - start).num_seconds();
        prayers.push(PrayerEntry {
            phase,
            arabic_name: phase.arabic_name().to_string(),
            timestamp_ms: start.timestamp_millis(),
            formatted_time: local_dt.format("%I:%M %p").to_string(),
            span_label: format_interval(span_secs),
        });
    }

    let (current_phase, current_start, next_phase, next_start) =
        resolve_current_and_next(now_utc, &times, tomorrow_fajr, today_date);

    let total_span = (next_start - current_start).num_seconds().max(1);
    let elapsed = (now_utc - current_start).num_seconds().clamp(0, total_span);
    let remaining_seconds = (next_start - now_utc).num_seconds().max(0);
    let progress = (elapsed as f64 / total_span as f64).clamp(0.0, 1.0);

    Ok(PrayerOverview {
        city_name: city_name.to_string(),
        current_phase,
        current_phase_arabic: current_phase.arabic_name().to_string(),
        next_phase,
        next_phase_arabic: next_phase.arabic_name().to_string(),
        next_prayer_timestamp_ms: next_start.timestamp_millis(),
        remaining_seconds,
        progress,
        span_label: format_interval(total_span),
        prayers,
    })
}

fn resolve_current_and_next(
    now_utc: DateTime<Utc>,
    times: &[(PrayerPhase, DateTime<Utc>); 5],
    tomorrow_fajr: DateTime<Utc>,
    _today_date: chrono::NaiveDate,
) -> (PrayerPhase, DateTime<Utc>, PrayerPhase, DateTime<Utc>) {
    if now_utc < times[0].1 {
        let yesterday_isha = times[4].1 - Duration::days(1);
        return (
            PrayerPhase::Isha,
            yesterday_isha,
            PrayerPhase::Fajr,
            times[0].1,
        );
    }

    for i in 0..4 {
        if now_utc >= times[i].1 && now_utc < times[i + 1].1 {
            return (times[i].0, times[i].1, times[i + 1].0, times[i + 1].1);
        }
    }

    (
        PrayerPhase::Isha,
        times[4].1,
        PrayerPhase::Fajr,
        tomorrow_fajr,
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn cairo_prayer_schedule_computes_five_prayers() {
        let overview = compute_prayer_overview(30.0444, 31.2357, "القاهرة")
            .expect("Cairo schedule should calculate");
        assert_eq!(overview.prayers.len(), 5);
        assert!((0.0..=1.0).contains(&overview.progress));
        assert!(overview.remaining_seconds >= 0);
    }

    #[test]
    fn format_interval_formats_arabic_hours_and_minutes() {
        assert_eq!(format_interval(3660), "1س 1د");
        assert_eq!(format_interval(7200), "2س");
        assert_eq!(format_interval(900), "15د");
    }
}
