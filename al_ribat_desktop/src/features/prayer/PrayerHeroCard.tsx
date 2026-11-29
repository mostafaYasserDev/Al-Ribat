import {
  Clock,
  MapPin,
  Moon,
  Sparkles,
  Sun,
  Sunrise,
  Sunset,
} from "lucide-react";

import {
  formatCountdown,
  PRAYER_PHASE_VISUALS,
} from "../../shared/prayerVisuals";
import type {
  ActivityItem,
  PrayerOverview,
  PrayerPhase,
} from "../../types/models";

interface PrayerHeroCardProps {
  overview: PrayerOverview;
  selectedPhase: PrayerPhase;
  activities: ActivityItem[];
  onSelectPhase: (phase: PrayerPhase) => void;
}

function PhaseIcon({
  phase,
  className,
}: {
  phase: PrayerPhase;
  className?: string;
}) {
  switch (phase) {
    case "fajr":
      return <Sunrise className={className} />;
    case "dhuhr":
      return <Sun className={className} />;
    case "asr":
      return <Clock className={className} />;
    case "maghrib":
      return <Sunset className={className} />;
    case "isha":
      return <Moon className={className} />;
  }
}

export function PrayerHeroCard({
  overview,
  selectedPhase,
  activities,
  onSelectPhase,
}: PrayerHeroCardProps) {
  const activeVisual = PRAYER_PHASE_VISUALS[overview.currentPhase];
  const progressPct = Math.round(overview.progress * 100);

  return (
    <section
      className="relative overflow-hidden rounded-[22px] p-6 text-white shadow-xl"
      style={{
        background: `linear-gradient(135deg, ${activeVisual.gradientFrom} 0%, ${activeVisual.gradientTo} 100%)`,
      }}
    >
      {/* Subtle Apple-style atmospheric glow */}
      <div
        className="pointer-events-none absolute -top-16 -left-16 h-56 w-56 rounded-full opacity-25 blur-3xl"
        style={{ backgroundColor: activeVisual.color }}
      />

      <div className="relative z-10 flex flex-wrap items-start justify-between gap-4">
        <div className="space-y-2">
          <div className="inline-flex items-center gap-2 rounded-full bg-white/12 px-3 py-1 text-xs font-medium backdrop-blur-md">
            <MapPin className="h-3.5 w-3.5 text-[#76C893]" />
            <span>{overview.cityName}</span>
            <span className="opacity-40">•</span>
            <Sparkles className="h-3.5 w-3.5 text-[#D8B26E]" />
            <span>مرحلة {overview.currentPhaseArabic}</span>
          </div>

          <div className="flex items-baseline gap-3">
            <h2 className="text-3xl font-extrabold tracking-tight">
              الرباط نحو صلاة {overview.nextPhaseArabic}
            </h2>
            <span className="rounded-lg bg-black/20 px-2.5 py-0.5 text-xs font-semibold text-white/90">
              النافذة {overview.spanLabel}
            </span>
          </div>

          <p className="text-sm text-white/75">{activeVisual.subtitle}</p>
        </div>

        {/* Live Next Prayer Countdown */}
        <div className="rounded-2xl bg-black/25 px-5 py-3 text-left backdrop-blur-md">
          <div className="text-[11px] font-medium text-white/70">
            المتبقي على {overview.nextPhaseArabic}
          </div>
          <div className="mt-0.5 font-mono text-3xl font-bold tracking-wider text-[#76C893]">
            {formatCountdown(overview.remainingSeconds)}
          </div>
        </div>
      </div>

      {/* Progress Bar across Current Prayer Phase */}
      <div className="relative z-10 mt-5 space-y-1.5">
        <div className="flex items-center justify-between text-xs text-white/75">
          <span>انقضى {progressPct}% من وقت المرحلة الحالية</span>
          <span>اضغط على أي صلاة لعرض مهامها</span>
        </div>
        <div className="h-2 w-full overflow-hidden rounded-full bg-white/15">
          <div
            className="h-full rounded-full bg-gradient-to-l from-[#76C893] to-[#D8B26E] transition-all duration-700"
            style={{ width: `${Math.max(4, progressPct)}%` }}
          />
        </div>
      </div>

      {/* Interactive 5-Prayer Phase Strip */}
      <div className="relative z-10 mt-5 grid grid-cols-5 gap-2.5">
        {overview.prayers.map((entry) => {
          const visual = PRAYER_PHASE_VISUALS[entry.phase];
          const isSelected = selectedPhase === entry.phase;
          const isCurrent = overview.currentPhase === entry.phase;
          const phaseTasks = activities.filter((a) => a.phase === entry.phase);
          const doneCount = phaseTasks.filter((a) => a.isDone).length;

          return (
            <button
              key={entry.phase}
              type="button"
              onClick={() => onSelectPhase(entry.phase)}
              className={`pressable group flex flex-col items-start rounded-2xl border p-3 text-right backdrop-blur-md ${
                isSelected
                  ? "border-white/50 bg-white/22 shadow-lg"
                  : "border-white/10 bg-black/20 hover:bg-white/12"
              }`}
            >
              <div className="flex w-full items-center justify-between">
                <div
                  className="flex h-7 w-7 items-center justify-center rounded-xl"
                  style={{ backgroundColor: `${visual.color}30` }}
                >
                  <PhaseIcon
                    phase={entry.phase}
                    className="h-4 w-4 text-white"
                  />
                </div>
                {isCurrent && (
                  <span className="rounded-full bg-[#76C893] px-2 py-0.5 text-[10px] font-bold text-[#0D1321]">
                    الآن
                  </span>
                )}
              </div>

              <div className="mt-2.5 text-sm font-bold">{entry.arabicName}</div>
              <div className="text-xs text-white/75">{entry.formattedTime}</div>

              <div className="mt-2 flex w-full items-center justify-between text-[11px] text-white/70">
                <span>
                  {phaseTasks.length === 0
                    ? "لا مهام"
                    : `${doneCount}/${phaseTasks.length} منجز`}
                </span>
                <span className="opacity-60">{entry.spanLabel}</span>
              </div>
            </button>
          );
        })}
      </div>
    </section>
  );
}
