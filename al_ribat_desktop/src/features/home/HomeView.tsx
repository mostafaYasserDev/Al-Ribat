import { useState, type FormEvent } from "react";
import {
  CheckCircle2,
  Circle,
  Pause,
  Play,
  Plus,
  RotateCcw,
  Timer,
  Trash2,
  Users,
} from "lucide-react";

import {
  formatCountdown,
  PRAYER_PHASE_VISUALS,
} from "../../shared/prayerVisuals";
import type {
  ActivityItem,
  PrayerOverview,
  PrayerPhase,
  TeamTaskItem,
} from "../../types/models";
import { PrayerHeroCard } from "../prayer/PrayerHeroCard";

interface HomeViewProps {
  overview: PrayerOverview;
  selectedPhase: PrayerPhase;
  onSelectPhase: (phase: PrayerPhase) => void;
  activities: ActivityItem[];
  teamTasks: TeamTaskItem[];
  onAddActivity: (
    title: string,
    phase: PrayerPhase,
    kind: "task" | "habit"
  ) => Promise<void>;
  onToggleActivity: (id: string) => Promise<void>;
  onDeleteActivity: (id: string) => Promise<void>;
  focusSecondsLeft: number;
  focusRunning: boolean;
  onToggleFocus: () => void;
  onResetFocus: (minutes: number) => void;
  onOpenTeam: () => void;
}

export function HomeView({
  overview,
  selectedPhase,
  onSelectPhase,
  activities,
  teamTasks,
  onAddActivity,
  onToggleActivity,
  onDeleteActivity,
  focusSecondsLeft,
  focusRunning,
  onToggleFocus,
  onResetFocus,
  onOpenTeam,
}: HomeViewProps) {
  const [newTitle, setNewTitle] = useState("");
  const [newKind, setNewKind] = useState<"task" | "habit">("task");
  const [submitting, setSubmitting] = useState(false);

  const phaseVisual = PRAYER_PHASE_VISUALS[selectedPhase];
  const filteredActivities = activities.filter(
    (a) => a.phase === selectedPhase
  );
  const doneCount = filteredActivities.filter((a) => a.isDone).length;

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    const trimmed = newTitle.trim();
    if (!trimmed || submitting) return;
    setSubmitting(true);
    try {
      await onAddActivity(trimmed, selectedPhase, newKind);
      setNewTitle("");
    } finally {
      setSubmitting(false);
    }
  }

  return (
    <div className="space-y-6 pb-8 animate-spring-in">
      <PrayerHeroCard
        overview={overview}
        selectedPhase={selectedPhase}
        activities={activities}
        onSelectPhase={onSelectPhase}
      />

      <div className="grid grid-cols-1 gap-6 lg:grid-cols-12">
        {/* Primary Column: Phase-Centered Tasks & Habits */}
        <div className="space-y-4 lg:col-span-8">
          <div className="ribat-card p-5">
            <div className="flex flex-wrap items-center justify-between gap-3 pb-4 border-b border-[var(--border-hairline)]">
              <div className="flex items-center gap-3">
                <span
                  className="h-3.5 w-3.5 rounded-full"
                  style={{ backgroundColor: phaseVisual.color }}
                />
                <div>
                  <h3 className="text-lg font-bold">
                    مهام وأوراد مرحلة {phaseVisual.arabicName}
                  </h3>
                  <p className="text-xs text-[var(--text-muted)]">
                    {filteredActivities.length === 0
                      ? "لا توجد مهام مجدولة لهذه المرحلة بعد"
                      : `أنجزت ${doneCount} من أصل ${filteredActivities.length}`}
                  </p>
                </div>
              </div>

              <div className="flex items-center gap-1.5 rounded-xl bg-[var(--bg-input)] p-1 text-xs">
                <button
                  type="button"
                  onClick={() => setNewKind("task")}
                  className={`pressable rounded-lg px-3 py-1 font-semibold ${
                    newKind === "task"
                      ? "bg-[var(--accent-primary)] text-[#0D1321]"
                      : "text-[var(--text-muted)]"
                  }`}
                >
                  مهمة
                </button>
                <button
                  type="button"
                  onClick={() => setNewKind("habit")}
                  className={`pressable rounded-lg px-3 py-1 font-semibold ${
                    newKind === "habit"
                      ? "bg-[var(--accent-primary)] text-[#0D1321]"
                      : "text-[var(--text-muted)]"
                  }`}
                >
                  عادة / ورد
                </button>
              </div>
            </div>

            {/* Quick Add Form */}
            <form onSubmit={handleSubmit} className="mt-4 flex gap-2.5">
              <input
                type="text"
                value={newTitle}
                onChange={(e) => setNewTitle(e.target.value)}
                placeholder={`أضف ${newKind === "task" ? "مهمة" : "ورد أو عادة"} لمرحلة ${phaseVisual.arabicName}...`}
                className="flex-1 rounded-[14px] bg-[var(--bg-input)] px-4 py-2.5 text-sm outline-none ring-1 ring-transparent focus:ring-[var(--accent-primary)]/50 transition"
              />
              <button
                type="submit"
                disabled={submitting || !newTitle.trim()}
                className="pressable inline-flex items-center gap-1.5 rounded-[14px] bg-[var(--accent-primary)] px-4 py-2.5 text-sm font-bold text-[#0D1321] disabled:opacity-40"
              >
                <Plus className="h-4 w-4" />
                <span>إضافة</span>
              </button>
            </form>

            {/* Grouped Inset List (Telegram + Apple iOS style) */}
            <div className="mt-4 divide-y divide-[var(--border-hairline)] overflow-hidden rounded-2xl border border-[var(--border-hairline)] bg-[var(--bg-base)]/40">
              {filteredActivities.length === 0 ? (
                <div className="p-8 text-center text-sm text-[var(--text-muted)]">
                  وقت مبارك! أضف مهمة أو عادة لتبدأ رباطك في مرحلة{" "}
                  {phaseVisual.arabicName}.
                </div>
              ) : (
                filteredActivities.map((item) => (
                  <div
                    key={item.id}
                    className="group flex items-center justify-between gap-3 px-4 py-3 transition hover:bg-white/[0.03]"
                  >
                    <button
                      type="button"
                      onClick={() => void onToggleActivity(item.id)}
                      className="pressable flex flex-1 items-center gap-3 text-right"
                    >
                      {item.isDone ? (
                        <CheckCircle2 className="h-5 w-5 shrink-0 text-[var(--accent-primary)]" />
                      ) : (
                        <Circle className="h-5 w-5 shrink-0 text-[var(--text-muted)]" />
                      )}
                      <span
                        className={`text-sm font-medium transition ${
                          item.isDone
                            ? "line-through text-[var(--text-muted)]"
                            : ""
                        }`}
                      >
                        {item.title}
                      </span>
                      <span className="rounded-md bg-[var(--bg-elevated)] px-2 py-0.5 text-[11px] text-[var(--text-muted)]">
                        {item.kind === "habit" ? "ورد" : "مهمة"}
                      </span>
                    </button>

                    <button
                      type="button"
                      onClick={() => void onDeleteActivity(item.id)}
                      title="حذف"
                      className="pressable rounded-lg bg-red-500/10 p-1.5 text-red-400 opacity-0 transition group-hover:opacity-100 hover:bg-red-500/20"
                    >
                      <Trash2 className="h-4 w-4" />
                    </button>
                  </div>
                ))
              )}
            </div>
          </div>
        </div>

        {/* Secondary Column: Live Focus Timer + Team Pulse */}
        <div className="space-y-4 lg:col-span-4">
          {/* Focus Timer Card */}
          <div className="ribat-card p-5">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-[#76C893]/15 text-[#76C893]">
                  <Timer className="h-5 w-5" />
                </div>
                <div>
                  <h3 className="text-base font-bold">جلسة التركيز</h3>
                  <p className="text-xs text-[var(--text-muted)]">
                    رباط عميق بدون تشتيت
                  </p>
                </div>
              </div>
              <span
                className={`rounded-full px-2.5 py-0.5 text-[11px] font-semibold ${
                  focusRunning
                    ? "bg-[#76C893]/15 text-[#76C893]"
                    : "bg-[var(--bg-elevated)] text-[var(--text-muted)]"
                }`}
              >
                {focusRunning ? "نشطة الآن" : "جاهزة"}
              </span>
            </div>

            <div className="my-5 text-center font-mono text-4xl font-extrabold tracking-wider text-[var(--accent-primary)]">
              {formatCountdown(focusSecondsLeft)}
            </div>

            <div className="flex items-center justify-center gap-2">
              <button
                type="button"
                onClick={onToggleFocus}
                className="pressable inline-flex flex-1 items-center justify-center gap-2 rounded-xl bg-[var(--accent-primary)] py-2.5 text-sm font-bold text-[#0D1321]"
              >
                {focusRunning ? (
                  <>
                    <Pause className="h-4 w-4" />
                    <span>إيقاف مؤقت</span>
                  </>
                ) : (
                  <>
                    <Play className="h-4 w-4" />
                    <span>بدء التركيز</span>
                  </>
                )}
              </button>
              <button
                type="button"
                onClick={() => onResetFocus(25)}
                title="إعادة ضبط ٢٥ دقيقة"
                className="pressable rounded-xl bg-[var(--bg-input)] p-2.5 text-[var(--text-muted)] hover:text-[var(--text-primary)]"
              >
                <RotateCcw className="h-4 w-4" />
              </button>
            </div>

            <div className="mt-3 grid grid-cols-3 gap-2 text-xs">
              {[25, 45, 60].map((min) => (
                <button
                  key={min}
                  type="button"
                  onClick={() => onResetFocus(min)}
                  className="pressable rounded-lg bg-[var(--bg-input)] py-1.5 font-medium text-[var(--text-muted)] hover:text-[var(--text-primary)]"
                >
                  {min} دقيقة
                </button>
              ))}
            </div>
          </div>

          {/* Team Projects Pulse */}
          <div className="ribat-card p-5">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-[#D8B26E]/15 text-[#D8B26E]">
                  <Users className="h-5 w-5" />
                </div>
                <div>
                  <h3 className="text-base font-bold">مشاريع الفريق</h3>
                  <p className="text-xs text-[var(--text-muted)]">
                    {teamTasks.filter((t) => t.status !== "done").length} مهام
                    نشطة للفريق
                  </p>
                </div>
              </div>
              <button
                type="button"
                onClick={onOpenTeam}
                className="pressable rounded-lg bg-[var(--bg-input)] px-3 py-1.5 text-xs font-semibold text-[var(--accent-primary)]"
              >
                فتح اللوحة
              </button>
            </div>

            <div className="mt-4 space-y-2">
              {teamTasks.slice(0, 3).map((task) => (
                <div
                  key={task.id}
                  className="flex items-center justify-between rounded-xl bg-[var(--bg-input)]/70 px-3 py-2 text-xs"
                >
                  <span className="truncate font-medium">{task.title}</span>
                  <span className="shrink-0 rounded-md bg-[var(--bg-elevated)] px-2 py-0.5 text-[11px] text-[#D8B26E]">
                    {task.assignee}
                  </span>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
