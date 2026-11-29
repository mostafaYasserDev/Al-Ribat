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
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum CalculationMethodId {
    Egyptian,
    UmmAlQura,
    Dubai,
    Karachi,
    MuslimWorldLeague,
    NorthAmerica,
    Kuwait,
    Qatar,
}

impl CalculationMethodId {
    pub fn from_str_id(s: &str) -> Self {
        match s {
            "umm_al_qura" => Self::UmmAlQura,
            "dubai" => Self::Dubai,
            "karachi" => Self::Karachi,
            "muslim_world_league" => Self::MuslimWorldLeague,
            "north_america" => Self::NorthAmerica,
            "kuwait" => Self::Kuwait,
            "qatar" => Self::Qatar,
            _ => Self::Egyptian,
        }
    }

    pub fn as_str(self) -> &'static str {
        match self {
            Self::Egyptian => "egyptian",
            Self::UmmAlQura => "umm_al_qura",
            Self::Dubai => "dubai",
            Self::Karachi => "karachi",
            Self::MuslimWorldLeague => "muslim_world_league",
            Self::NorthAmerica => "north_america",
            Self::Kuwait => "kuwait",
            Self::Qatar => "qatar",
        }
    }

    fn to_salah_method(self) -> Method {
        match self {
            Self::Egyptian => Method::Egyptian,
            Self::UmmAlQura => Method::UmmAlQura,
            Self::Dubai => Method::Dubai,
            Self::Karachi => Method::Karachi,
            Self::MuslimWorldLeague => Method::MuslimWorldLeague,
            Self::NorthAmerica => Method::NorthAmerica,
            Self::Kuwait => Method::Kuwait,
            Self::Qatar => Method::Qatar,
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum MadhabId {
    Shafi,
    Hanafi,
}

impl MadhabId {
    pub fn from_str_id(s: &str) -> Self {
        if s.eq_ignore_ascii_case("hanafi") {
            Self::Hanafi
        } else {
            Self::Shafi
        }
    }

    pub fn as_str(self) -> &'static str {
        match self {
            Self::Shafi => "shafi",
            Self::Hanafi => "hanafi",
        }
    }

    fn to_salah_madhab(self) -> Madhab {
        match self {
            Self::Shafi => Madhab::Shafi,
            Self::Hanafi => Madhab::Hanafi,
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
    pub short_time: String,
    pub span_label: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct PrayerOverview {
    pub city_name: String,
    pub calculation_method: String,
    pub madhab: String,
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

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct CitySearchResult {
    pub name: String,
    pub country: String,
    pub latitude: f64,
    pub longitude: f64,
}

/// Infers regional prayer calculation method and madhab from city label or coordinates,
/// matching `LocationPrayerDefaults.infer` in the mobile app.
pub fn infer_prayer_defaults(
    city_label: Option<&str>,
    latitude: f64,
    longitude: f64,
) -> (CalculationMethodId, MadhabId) {
    let label = city_label.unwrap_or("").to_lowercase();
    if label.contains("cairo")
        || label.contains("alexandria")
        || label.contains("egypt")
        || label.contains("القاهرة")
        || label.contains("الإسكندرية")
        || label.contains("مصر")
    {
        return (CalculationMethodId::Egyptian, MadhabId::Shafi);
    }
    if label.contains("dubai")
        || label.contains("abu dhabi")
        || label.contains("دبي")
        || label.contains("أبوظبي")
        || label.contains("الإمارات")
    {
        return (CalculationMethodId::Dubai, MadhabId::Shafi);
    }
    if label.contains("makkah")
        || label.contains("mecca")
        || label.contains("madinah")
        || label.contains("riyadh")
        || label.contains("jeddah")
        || label.contains("مكة")
        || label.contains("المدينة")
        || label.contains("الرياض")
        || label.contains("جدة")
        || label.contains("السعودية")
    {
        return (CalculationMethodId::UmmAlQura, MadhabId::Shafi);
    }
    if label.contains("karachi")
        || label.contains("lahore")
        || label.contains("islamabad")
        || label.contains("dhaka")
    {
        return (CalculationMethodId::Karachi, MadhabId::Hanafi);
    }
    if label.contains("istanbul") || label.contains("ankara") || label.contains("إسطنبول") {
        return (CalculationMethodId::MuslimWorldLeague, MadhabId::Hanafi);
    }

    if (22.0..=31.7).contains(&latitude) && (24.7..=36.9).contains(&longitude) {
        return (CalculationMethodId::Egyptian, MadhabId::Shafi);
    }
    if (22.6..=26.1).contains(&latitude) && (51.5..=56.4).contains(&longitude) {
        return (CalculationMethodId::Dubai, MadhabId::Shafi);
    }
    if (16.3..=32.2).contains(&latitude) && (34.5..=55.7).contains(&longitude) {
        return (CalculationMethodId::UmmAlQura, MadhabId::Shafi);
    }
    if (6.0..=37.1).contains(&latitude) && (60.8..=97.4).contains(&longitude) {
        return (CalculationMethodId::Karachi, MadhabId::Hanafi);
    }
    if (35.8..=42.1).contains(&latitude) && (26.0..=44.8).contains(&longitude) {
        return (CalculationMethodId::MuslimWorldLeague, MadhabId::Hanafi);
    }

    (CalculationMethodId::MuslimWorldLeague, MadhabId::Shafi)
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
    method: CalculationMethodId,
    madhab: MadhabId,
) -> Result<PrayerOverview, AppError> {
    let now_local = Local::now();
    let now_utc: DateTime<Utc> = now_local.with_timezone(&Utc);
    let coords = Coordinates::new(latitude, longitude);
    let params = Configuration::with(method.to_salah_method(), madhab.to_salah_madhab());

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
            short_time: local_dt.format("%-I:%M").to_string(),
            span_label: format_interval(span_secs),
        });
    }

    let (current_phase, current_start, next_phase, next_start) =
        resolve_current_and_next(now_utc, &times, tomorrow_fajr);

    let total_span = (next_start - current_start).num_seconds().max(1);
    let elapsed = (now_utc - current_start).num_seconds().clamp(0, total_span);
    let remaining_seconds = (next_start - now_utc).num_seconds().max(0);
    let progress = (elapsed as f64 / total_span as f64).clamp(0.0, 1.0);

    Ok(PrayerOverview {
        city_name: city_name.to_string(),
        calculation_method: method.as_str().to_string(),
        madhab: madhab.as_str().to_string(),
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

#[derive(Deserialize)]
struct IpApiResp {
    status: Option<String>,
    city: Option<String>,
    country: Option<String>,
    lat: Option<f64>,
    lon: Option<f64>,
}

#[derive(Deserialize)]
struct OpenMeteoGeoResp {
    results: Option<Vec<OpenMeteoGeoItem>>,
}

#[derive(Deserialize)]
struct OpenMeteoGeoItem {
    name: String,
    country: Option<String>,
    latitude: f64,
    longitude: f64,
}

pub async fn detect_location_auto() -> Result<CitySearchResult, AppError> {
    let client = reqwest::Client::builder()
        .timeout(std::time::Duration::from_secs(6))
        .build()
        .map_err(|e| AppError::Prayer(e.to_string()))?;

    let resp: IpApiResp = client
        .get("http://ip-api.com/json/?fields=status,city,country,lat,lon")
        .send()
        .await
        .map_err(|e| AppError::Prayer(format!("تعذر الاتصال بخدمة تحديد الموقع: {e}")))?
        .json()
        .await
        .map_err(|e| AppError::Prayer(e.to_string()))?;

    if resp.status.as_deref() == Some("success") {
        if let (Some(lat), Some(lon)) = (resp.lat, resp.lon) {
            return Ok(CitySearchResult {
                name: resp.city.unwrap_or_else(|| "موقعي الحالي".to_string()),
                country: resp.country.unwrap_or_default(),
                latitude: lat,
                longitude: lon,
            });
        }
    }

    Err(AppError::Prayer(
        "لم نتمكن من تحديد الموقع تلقائياً — يمكنك اختيار المدينة يدوياً".to_string(),
    ))
}

pub async fn search_cities(query: &str) -> Result<Vec<CitySearchResult>, AppError> {
    let trimmed = query.trim();
    if trimmed.is_empty() {
        return Ok(Vec::new());
    }

    let client = reqwest::Client::builder()
        .timeout(std::time::Duration::from_secs(6))
        .build()
        .map_err(|e| AppError::Prayer(e.to_string()))?;

    let resp: OpenMeteoGeoResp = client
        .get("https://geocoding-api.open-meteo.com/v1/search")
        .query(&[("name", trimmed), ("count", "6"), ("language", "ar")])
        .send()
        .await
        .map_err(|e| AppError::Prayer(format!("تعذر البحث عن المدينة: {e}")))?
        .json()
        .await
        .map_err(|e| AppError::Prayer(e.to_string()))?;

    let items = resp
        .results
        .unwrap_or_default()
        .into_iter()
        .map(|item| CitySearchResult {
            name: item.name,
            country: item.country.unwrap_or_default(),
            latitude: item.latitude,
            longitude: item.longitude,
        })
        .collect();

    Ok(items)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn cairo_and_makkah_infer_correct_defaults() {
        assert_eq!(
            infer_prayer_defaults(Some("القاهرة"), 30.0444, 31.2357),
            (CalculationMethodId::Egyptian, MadhabId::Shafi)
        );
        assert_eq!(
            infer_prayer_defaults(Some("مكة المكرمة"), 21.3891, 39.8579),
            (CalculationMethodId::UmmAlQura, MadhabId::Shafi)
        );
        assert_eq!(
            infer_prayer_defaults(Some("Karachi"), 24.86, 67.0),
            (CalculationMethodId::Karachi, MadhabId::Hanafi)
        );
    }

    #[test]
    fn prayer_schedule_calculates_with_different_methods() {
        let egypt = compute_prayer_overview(
            30.0444,
            31.2357,
            "القاهرة",
            CalculationMethodId::Egyptian,
            MadhabId::Shafi,
        )
        .expect("Egypt schedule");
        let makkah = compute_prayer_overview(
            21.3891,
            39.8579,
            "مكة",
            CalculationMethodId::UmmAlQura,
            MadhabId::Shafi,
        )
        .expect("Makkah schedule");
        assert_eq!(egypt.prayers.len(), 5);
        assert_eq!(makkah.prayers.len(), 5);
    }
}
