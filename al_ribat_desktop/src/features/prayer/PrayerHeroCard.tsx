import { Clock, MapPin, Moon, Sun, Sunrise, Sunset } from "lucide-react";

import {
  formatArabicRemaining,
  PRAYER_PHASE_VISUALS,
} from "../../shared/prayerVisuals";
import type { PrayerOverview, PrayerPhase } from "../../types/models";

interface PrayerHeroCardProps {
  overview: PrayerOverview;
  selectedPhase: PrayerPhase;
  isLight: boolean;
  onSelectPhase: (phase: PrayerPhase) => void;
}

function PhaseIcon({
  phase,
  className,
  color,
}: {
  phase: PrayerPhase;
  className?: string;
  color?: string;
}) {
  const style = color ? { color } : undefined;
  switch (phase) {
    case "fajr":
      return <Sunrise className={className} style={style} />;
    case "dhuhr":
      return <Sun className={className} style={style} />;
    case "asr":
      return <Clock className={className} style={style} />;
    case "maghrib":
      return <Sunset className={className} style={style} />;
    case "isha":
      return <Moon className={className} style={style} />;
  }
}

export function PrayerHeroCard({
  overview,
  selectedPhase,
  isLight,
  onSelectPhase,
}: PrayerHeroCardProps) {
  const currentVisual = PRAYER_PHASE_VISUALS[overview.currentPhase];
  const progressPct = Math.min(100, Math.max(0, overview.progress * 100));
  const remainingText = formatArabicRemaining(overview.remainingSeconds);

  const activeIdx = Math.max(
    0,
    overview.prayers.findIndex((p) => p.phase === selectedPhase)
  );
  const activePrayer = overview.prayers[activeIdx] ?? overview.prayers[0];
  const nextOfActive =
    activeIdx + 1 < overview.prayers.length
      ? overview.prayers[activeIdx + 1]
      : overview.prayers[0];

  const gradient = isLight
    ? `linear-gradient(135deg, ${currentVisual.lightFrom} 0%, ${currentVisual.lightTo} 100%)`
    : `linear-gradient(135deg, ${currentVisual.darkFrom} 0%, ${currentVisual.darkTo} 100%)`;

  return (
    <section
      className="rounded-[24px] p-4 shadow-lg transition-all duration-500"
      style={{
        background: gradient,
        border: isLight
          ? "1px solid rgba(31, 111, 74, 0.14)"
          : "1px solid rgba(255, 255, 255, 0.10)",
      }}
    >
      {/* Header matching HomePrayerHeroCard */}
      <div className="flex items-center justify-between gap-3">
        <div className="flex items-center gap-3">
          <div
            className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl"
            style={{
              backgroundColor: isLight
                ? `${currentVisual.color}26`
                : "rgba(255,255,255,0.14)",
            }}
          >
            <PhaseIcon
              phase={overview.currentPhase}
              className="h-5 w-5"
              color={isLight ? currentVisual.color : "#FFFFFF"}
            />
          </div>

          <div>
            <h2
              className="text-[16px] font-extrabold leading-tight"
              style={{ color: isLight ? "#142018" : "#FFFFFF" }}
            >
              رباط ما بعد {overview.currentPhaseArabic}
            </h2>
            <p
              className="mt-0.5 text-[12.5px] font-semibold"
              style={{ color: isLight ? "#1F6F4A" : "#FDE68A" }}
            >
              {remainingText} حتى أذان {overview.nextPhaseArabic}
            </p>
          </div>
        </div>

        <div
          className="inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-semibold"
          style={{
            backgroundColor: isLight
              ? "rgba(255,255,255,0.72)"
              : "rgba(0,0,0,0.22)",
            color: isLight ? "#2C3530" : "rgba(255,255,255,0.85)",
          }}
        >
          <MapPin className="h-3.5 w-3.5 text-[#76C893]" />
          <span>{overview.cityName}</span>
        </div>
      </div>

      {/* Thin 4.5px Progress Bar */}
      <div
        className="mt-3 h-[4.5px] w-full overflow-hidden rounded-full"
        style={{
          backgroundColor: isLight
            ? "rgba(31, 111, 74, 0.14)"
            : "rgba(255,255,255,0.22)",
        }}
      >
        <div
          className="h-full rounded-full transition-all duration-500"
          style={{
            width: `${Math.max(3, progressPct)}%`,
            backgroundColor: isLight ? "#1F6F4A" : "#D8B26E",
          }}
        />
      </div>

      {/* SlidingPrayerDock matching Flutter _SlidingPrayerDock */}
      <div
        className="relative mt-3 rounded-[17px] p-1"
        style={{
          backgroundColor: isLight
            ? "rgba(255,255,255,0.88)"
            : "rgba(0,0,0,0.30)",
        }}
      >
        <div className="relative grid h-[70px] grid-cols-5">
          {/* Animated Sliding Pill (RTL: starts from right, moves left by activeIdx * 100%) */}
          <div
            className="pointer-events-none absolute top-0 bottom-0 right-0 w-1/5 rounded-[13px] shadow-md transition-transform duration-300"
            style={{
              backgroundColor: isLight ? "#1F6F4A" : "#76C893",
              transform: `translateX(-${activeIdx * 100}%)`,
              transitionTimingFunction: "cubic-bezier(0.22, 1, 0.36, 1)",
            }}
          />

          {overview.prayers.map((prayer) => {
            const isSelected = prayer.phase === selectedPhase;
            const isNow = prayer.phase === overview.currentPhase;
            const visual = PRAYER_PHASE_VISUALS[prayer.phase];

            return (
              <button
                key={prayer.phase}
                type="button"
                onClick={() => onSelectPhase(prayer.phase)}
                className="relative z-10 flex flex-col items-center justify-center rounded-[13px] transition-colors"
              >
                <PhaseIcon
                  phase={prayer.phase}
                  className="h-[19px] w-[19px]"
                  color={
                    isSelected
                      ? isLight
                        ? "#FFFFFF"
                        : "#0D1321"
                      : visual.color
                  }
                />
                <span
                  className="mt-1 text-[11.5px] leading-none"
                  style={{
                    fontWeight: isSelected || isNow ? 800 : 600,
                    color: isSelected
                      ? isLight
                        ? "#FFFFFF"
                        : "#0D1321"
                      : isLight
                        ? "#1A1F24"
                        : "#FFFFFF",
                  }}
                >
                  {prayer.arabicName}
                </span>
                <span
                  className="mt-1 flex items-center gap-1 text-[10.5px] leading-none"
                  style={{
                    color: isSelected
                      ? isLight
                        ? "rgba(255,255,255,0.9)"
                        : "rgba(13,19,33,0.85)"
                      : isLight
                        ? "#5C6560"
                        : "rgba(255,255,255,0.72)",
                  }}
                >
                  {isNow && (
                    <span
                      className="inline-block h-1.5 w-1.5 rounded-full"
                      style={{
                        backgroundColor: isSelected
                          ? isLight
                            ? "#FFFFFF"
                            : "#0D1321"
                          : "#34C759",
                      }}
                    />
                  )}
                  <span>{prayer.shortTime}</span>
                </span>
              </button>
            );
          })}
        </div>
      </div>

      {/* Bottom Interval Info Bar */}
      {activePrayer && nextOfActive && (
        <div
          className="mt-2 flex items-center gap-2 rounded-[13px] px-3 py-2 text-xs"
          style={{
            backgroundColor: isLight
              ? "rgba(255,255,255,0.78)"
              : "rgba(0,0,0,0.24)",
            border: isLight
              ? "1px solid rgba(26,31,36,0.08)"
              : "1px solid rgba(255,255,255,0.08)",
          }}
        >
          <Clock
            className="h-4 w-4 shrink-0"
            style={{ color: isLight ? "#1F6F4A" : "#F59E0B" }}
          />
          <p className="truncate">
            <span
              className="font-semibold"
              style={{ color: isLight ? "#1A1F24" : "#FFFFFF" }}
            >
              من {activePrayer.arabicName} إلى {nextOfActive.arabicName}:{" "}
            </span>
            <span
              className="font-extrabold"
              style={{ color: isLight ? "#1F6F4A" : "#FDE68A" }}
            >
              {activePrayer.spanLabel}
            </span>
            <span
              className="mx-1.5"
              style={{ color: isLight ? "#5C6560" : "rgba(255,255,255,0.72)" }}
            >
              {selectedPhase === overview.currentPhase
                ? `• متبقي ${remainingText}`
                : `(حتى ${nextOfActive.shortTime})`}
            </span>
          </p>
        </div>
      )}
    </section>
  );
}
