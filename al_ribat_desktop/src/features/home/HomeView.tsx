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
  isLight: boolean;
  onSelectPhase: (phase: PrayerPhase) => void;
  activities: ActivityItem[];
  teamTasks: TeamTaskItem[];
  onOpenAddModal: () => void;
  onToggleActivity: (id: string) => Promise<void>;
  onUpdateProgress: (id: string, delta: number) => Promise<void>;
  onDeleteActivity: (id: string) => Promise<void>;
  focusSecondsLeft: number;
  focusRunning: boolean;
  onToggleFocus: () => void;
  onResetFocus: (minutes: number) => void;
  onOpenTeam: () => void;
}

function ActivitySection({
  title,
  items,
  onToggle,
  onUpdateProgress,
  onDelete,
}: {
  title: string;
  items: ActivityItem[];
  onToggle: (id: string) => Promise<void>;
  onUpdateProgress: (id: string, delta: number) => Promise<void>;
  onDelete: (id: string) => Promise<void>;
}) {
  if (items.length === 0) return null;

  return (
    <div className="space-y-2">
      <div className="flex items-center justify-between px-1">
        <h4 className="text-xs font-extrabold text-[var(--text-muted)]">
          {title}
        </h4>
        <span className="text-[11px] text-[var(--text-muted)]">
          {items.filter((i) => i.isDone).length}/{items.length}
        </span>
      </div>

      <div className="divide-y divide-[var(--border-hairline)] overflow-hidden rounded-2xl border border-[var(--border-hairline)] bg-[var(--bg-base)]/40">
        {items.map((item) => {
          const pct =
            item.isMeasurable && item.targetGoal && item.targetGoal > 0
              ? Math.min(100, Math.round((item.progress / item.targetGoal) * 100))
              : 0;
          return (
            <div
              key={item.id}
              className="group px-4 py-3 transition hover:bg-white/[0.03]"
            >
              <div className="flex items-center justify-between gap-3">
                <button
                  type="button"
                  onClick={() => void onToggle(item.id)}
                  className="pressable flex flex-1 items-center gap-3 text-right"
                >
                  {item.isDone ? (
                    <CheckCircle2 className="h-5 w-5 shrink-0 text-[var(--accent-primary)]" />
                  ) : (
                    <Circle className="h-5 w-5 shrink-0 text-[var(--text-muted)]" />
                  )}
                  <div className="min-w-0 flex-1">
                    <div
                      className={`truncate text-sm font-semibold ${
                        item.isDone
                          ? "line-through text-[var(--text-muted)]"
                          : ""
                      }`}
                    >
                      {item.title}
                    </div>
                    {item.description && (
                      <div className="truncate text-[11px] text-[var(--text-muted)]">
                        {item.description}
                      </div>
                    )}
                  </div>
                </button>

                <div className="flex items-center gap-1.5">
                  {item.isMeasurable && (
                    <>
                      <button
                        type="button"
                        onClick={() => void onUpdateProgress(item.id, 1)}
                        className="pressable rounded-lg bg-[var(--accent-primary)]/15 px-2 py-1 text-[11px] font-bold text-[var(--accent-primary)]"
                      >
                        +١
                      </button>
                      <button
                        type="button"
                        onClick={() => void onUpdateProgress(item.id, 5)}
                        className="pressable rounded-lg bg-[var(--accent-primary)]/15 px-2 py-1 text-[11px] font-bold text-[var(--accent-primary)]"
                      >
                        +٥
                      </button>
                    </>
                  )}
                  <button
                    type="button"
                    onClick={() => void onDelete(item.id)}
                    title="حذف"
                    className="pressable rounded-lg bg-red-500/10 p-1.5 text-red-400 opacity-0 transition group-hover:opacity-100 hover:bg-red-500/20"
                  >
                    <Trash2 className="h-3.5 w-3.5" />
                  </button>
                </div>
              </div>

              {item.isMeasurable && item.targetGoal && (
                <div className="mt-2.5 flex items-center gap-3 pr-8">
                  <div className="h-1.5 flex-1 overflow-hidden rounded-full bg-[var(--bg-elevated)]">
                    <div
                      className="h-full rounded-full bg-[var(--accent-primary)] transition-all duration-300"
                      style={{ width: `${pct}%` }}
                    />
                  </div>
                  <span className="text-[11px] font-semibold text-[var(--text-muted)]">
                    {item.progress} / {item.targetGoal} {item.goalUnit ?? ""}
                  </span>
                </div>
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
}

export function HomeView({
  overview,
  selectedPhase,
  isLight,
  onSelectPhase,
  activities,
  teamTasks,
  onOpenAddModal,
  onToggleActivity,
  onUpdateProgress,
  onDeleteActivity,
  focusSecondsLeft,
  focusRunning,
  onToggleFocus,
  onResetFocus,
  onOpenTeam,
}: HomeViewProps) {
  const phaseVisual = PRAYER_PHASE_VISUALS[selectedPhase];

  const beforeItems = activities.filter(
    (a) =>
      a.activityType === "beforePrayer" && a.linkedPrayer === selectedPhase
  );
  const afterItems = activities.filter(
    (a) => a.activityType === "afterPrayer" && a.linkedPrayer === selectedPhase
  );
  const independentItems = activities.filter(
    (a) => a.activityType === "independent"
  );

  const phaseCount = beforeItems.length + afterItems.length;

  return (
    <div className="space-y-6 pb-8 animate-spring-in">
      <PrayerHeroCard
        overview={overview}
        selectedPhase={selectedPhase}
        isLight={isLight}
        onSelectPhase={onSelectPhase}
      />

      <div className="grid grid-cols-1 gap-6 lg:grid-cols-12">
        {/* Primary Column: Before/After Prayer + Independent Activities */}
        <div className="space-y-4 lg:col-span-8">
          <div className="ribat-card space-y-5 p-5">
            <div className="flex flex-wrap items-center justify-between gap-3 border-b border-[var(--border-hairline)] pb-4">
              <div className="flex items-center gap-3">
                <span
                  className="h-3.5 w-3.5 rounded-full"
                  style={{ backgroundColor: phaseVisual.color }}
                />
                <div>
                  <h3 className="text-lg font-bold">
                    مهام وأوراد {phaseVisual.arabicName}
                  </h3>
                  <p className="text-xs text-[var(--text-muted)]">
                    {phaseCount === 0
                      ? "لا توجد مهام مرتبطة بهذه الصلاة بعد"
                      : `${phaseCount} أنشطة مجدولة قبل وبعد ${phaseVisual.arabicName}`}
                  </p>
                </div>
              </div>

              <button
                type="button"
                onClick={onOpenAddModal}
                className="pressable inline-flex items-center gap-1.5 rounded-[14px] bg-[var(--accent-primary)] px-4 py-2 text-xs font-extrabold text-[#0D1321]"
              >
                <Plus className="h-4 w-4" />
                <span>إضافة نشاط</span>
              </button>
            </div>

            {phaseCount === 0 && independentItems.length === 0 ? (
              <div className="rounded-2xl border border-dashed border-[var(--border-hairline)] p-8 text-center text-sm text-[var(--text-muted)]">
                أضف مهمتك الأولى وحدد هل هي قبل الصلاة أم بعدها أم نشاط مستقل.
              </div>
            ) : (
              <div className="space-y-5">
                <ActivitySection
                  title={`قبل صلاة ${phaseVisual.arabicName}`}
                  items={beforeItems}
                  onToggle={onToggleActivity}
                  onUpdateProgress={onUpdateProgress}
                  onDelete={onDeleteActivity}
                />
                <ActivitySection
                  title={`بعد صلاة ${phaseVisual.arabicName}`}
                  items={afterItems}
                  onToggle={onToggleActivity}
                  onUpdateProgress={onUpdateProgress}
                  onDelete={onDeleteActivity}
                />
                <ActivitySection
                  title="الأنشطة المستقلة"
                  items={independentItems}
                  onToggle={onToggleActivity}
                  onUpdateProgress={onUpdateProgress}
                  onDelete={onDeleteActivity}
                />
              </div>
            )}
          </div>
        </div>

        {/* Secondary Column: Focus Timer + Team Pulse */}
        <div className="space-y-4 lg:col-span-4">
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
                لوحة الفريق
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
