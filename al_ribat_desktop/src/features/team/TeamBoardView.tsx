import { useState, type FormEvent } from "react";
import { ArrowLeft, Plus, Users } from "lucide-react";

import { PRAYER_PHASE_VISUALS } from "../../shared/prayerVisuals";
import type {
  PrayerPhase,
  ProjectItem,
  TeamTaskItem,
  TeamTaskStatus,
} from "../../types/models";

interface TeamBoardViewProps {
  projects: ProjectItem[];
  tasks: TeamTaskItem[];
  onAddTask: (
    projectId: string,
    title: string,
    assignee: string,
    phase: PrayerPhase
  ) => Promise<void>;
  onMoveTask: (id: string, status: TeamTaskStatus) => Promise<void>;
}

const COLUMNS: { status: TeamTaskStatus; label: string; badge: string }[] = [
  { status: "todo", label: "قيد الانتظار", badge: "bg-slate-500/15 text-slate-300" },
  { status: "doing", label: "قيد التنفيذ", badge: "bg-[#3B82F6]/15 text-[#60A5FA]" },
  { status: "review", label: "مراجعة", badge: "bg-[#D8B26E]/15 text-[#D8B26E]" },
  { status: "done", label: "مكتمل", badge: "bg-[#76C893]/15 text-[#76C893]" },
];

const NEXT_STATUS: Record<TeamTaskStatus, TeamTaskStatus | null> = {
  todo: "doing",
  doing: "review",
  review: "done",
  done: null,
};

export function TeamBoardView({
  projects,
  tasks,
  onAddTask,
  onMoveTask,
}: TeamBoardViewProps) {
  const [title, setTitle] = useState("");
  const [assignee, setAssignee] = useState("مصطفى");
  const [phase, setPhase] = useState<PrayerPhase>("dhuhr");

  const activeProject = projects[0];

  async function handleAdd(e: FormEvent) {
    e.preventDefault();
    if (!activeProject || !title.trim()) return;
    await onAddTask(activeProject.id, title.trim(), assignee.trim() || "عضو", phase);
    setTitle("");
  }

  return (
    <div className="space-y-6 pb-8 animate-spring-in">
      <div className="ribat-card flex flex-wrap items-center justify-between gap-4 p-5">
        <div className="flex items-center gap-3">
          <div className="flex h-11 w-11 items-center justify-center rounded-2xl bg-[#76C893]/15 text-[#76C893]">
            <Users className="h-6 w-6" />
          </div>
          <div>
            <h2 className="text-xl font-bold">
              {activeProject ? activeProject.name : "مشاريع الفريق المشتركة"}
            </h2>
            <p className="text-xs text-[var(--text-muted)]">
              {activeProject?.description ??
                "لوحة عمل جماعية متزامنة ومشفرة E2EE لمتابعة مهام الفريق حول أوقات الصلاة"}
            </p>
          </div>
        </div>

        <form onSubmit={handleAdd} className="flex flex-wrap items-center gap-2">
          <input
            type="text"
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            placeholder="مهمة جديدة للفريق..."
            className="w-56 rounded-xl bg-[var(--bg-input)] px-3.5 py-2 text-sm outline-none focus:ring-1 focus:ring-[var(--accent-primary)]"
          />
          <input
            type="text"
            value={assignee}
            onChange={(e) => setAssignee(e.target.value)}
            placeholder="المسؤول"
            className="w-28 rounded-xl bg-[var(--bg-input)] px-3 py-2 text-sm outline-none"
          />
          <select
            value={phase}
            onChange={(e) => setPhase(e.target.value as PrayerPhase)}
            className="rounded-xl bg-[var(--bg-input)] px-3 py-2 text-sm outline-none"
          >
            {(Object.keys(PRAYER_PHASE_VISUALS) as PrayerPhase[]).map((p) => (
              <option key={p} value={p}>
                {PRAYER_PHASE_VISUALS[p].arabicName}
              </option>
            ))}
          </select>
          <button
            type="submit"
            disabled={!title.trim()}
            className="pressable inline-flex items-center gap-1.5 rounded-xl bg-[var(--accent-primary)] px-4 py-2 text-sm font-bold text-[#0D1321] disabled:opacity-40"
          >
            <Plus className="h-4 w-4" />
            <span>إضافة</span>
          </button>
        </form>
      </div>

      <div className="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-4">
        {COLUMNS.map((col) => {
          const colTasks = tasks.filter((t) => t.status === col.status);
          return (
            <div key={col.status} className="ribat-card flex flex-col p-4">
              <div className="mb-3 flex items-center justify-between">
                <span className="text-sm font-bold">{col.label}</span>
                <span
                  className={`rounded-full px-2.5 py-0.5 text-xs font-bold ${col.badge}`}
                >
                  {colTasks.length}
                </span>
              </div>

              <div className="space-y-2.5">
                {colTasks.map((task) => {
                  const phaseVisual = PRAYER_PHASE_VISUALS[task.phase];
                  const next = NEXT_STATUS[task.status];
                  return (
                    <div
                      key={task.id}
                      className="rounded-2xl border border-[var(--border-hairline)] bg-[var(--bg-base)]/50 p-3.5 transition hover:border-[var(--accent-primary)]/30"
                    >
                      <div className="text-sm font-semibold leading-snug">
                        {task.title}
                      </div>
                      <div className="mt-3 flex items-center justify-between text-xs">
                        <div className="flex items-center gap-1.5">
                          <span className="rounded-lg bg-[var(--bg-elevated)] px-2 py-0.5 text-[#D8B26E]">
                            {task.assignee}
                          </span>
                          <span
                            className="rounded-lg px-2 py-0.5 text-[11px]"
                            style={{
                              backgroundColor: `${phaseVisual.color}20`,
                              color: phaseVisual.color,
                            }}
                          >
                            {phaseVisual.arabicName}
                          </span>
                        </div>
                        {next && (
                          <button
                            type="button"
                            onClick={() => void onMoveTask(task.id, next)}
                            title="نقل للمرحلة التالية"
                            className="pressable rounded-lg bg-[var(--accent-primary)]/15 p-1 text-[var(--accent-primary)] hover:bg-[var(--accent-primary)]/25"
                          >
                            <ArrowLeft className="h-3.5 w-3.5" />
                          </button>
                        )}
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}
