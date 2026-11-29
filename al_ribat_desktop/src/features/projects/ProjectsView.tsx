import { useState, type FormEvent } from "react";
import {
  CheckCircle2,
  ChevronDown,
  ChevronLeft,
  Circle,
  FolderKanban,
  Plus,
  Users,
  X,
} from "lucide-react";

import type { ActivityItem, ProjectItem } from "../../types/models";

interface ProjectsViewProps {
  projects: ProjectItem[];
  activities: ActivityItem[];
  onCreateProject: (
    name: string,
    description: string,
    colorHex: string,
    isTeam: boolean,
    groupNames: string[]
  ) => Promise<void>;
  onToggleActivity: (id: string) => Promise<void>;
  onOpenAddTask: () => void;
  onOpenTeamKanban: () => void;
}

const PROJECT_COLORS = [
  "#76C893",
  "#D8B26E",
  "#3B82F6",
  "#F59E0B",
  "#F43F5E",
  "#7C3AED",
];

export function ProjectsView({
  projects,
  activities,
  onCreateProject,
  onToggleActivity,
  onOpenAddTask,
  onOpenTeamKanban,
}: ProjectsViewProps) {
  const [selectedId, setSelectedId] = useState<string>(projects[0]?.id ?? "");
  const [collapsedGroups, setCollapsedGroups] = useState<Record<string, boolean>>({});
  const [createOpen, setCreateOpen] = useState(false);

  const [name, setName] = useState("");
  const [description, setDescription] = useState("");
  const [colorHex, setColorHex] = useState("#76C893");
  const [isTeam, setIsTeam] = useState(false);
  const [groupsText, setGroupsText] = useState("التخطيط، التنفيذ، المراجعة");

  const activeProject =
    projects.find((p) => p.id === selectedId) ?? projects[0] ?? null;

  const projectTasks = activeProject
    ? activities.filter((a) => a.projectId === activeProject.id)
    : [];

  async function handleCreate(e: FormEvent) {
    e.preventDefault();
    if (!name.trim()) return;
    const groups = groupsText
      .split(/[،,]/)
      .map((s) => s.trim())
      .filter(Boolean);
    await onCreateProject(
      name.trim(),
      description.trim(),
      colorHex,
      isTeam,
      groups
    );
    setName("");
    setDescription("");
    setCreateOpen(false);
  }

  return (
    <div className="space-y-6 pb-8 animate-spring-in">
      <div className="ribat-card flex flex-wrap items-center justify-between gap-4 p-5">
        <div className="flex items-center gap-3">
          <div className="flex h-11 w-11 items-center justify-center rounded-2xl bg-[var(--accent-primary)]/15 text-[var(--accent-primary)]">
            <FolderKanban className="h-6 w-6" />
          </div>
          <div>
            <h2 className="text-xl font-bold">المشاريع والمجموعات</h2>
            <p className="text-xs text-[var(--text-muted)]">
              إدارة المشاريع الشخصية ومشاريع الفريق مع تقسيم المهام لمجموعات
            </p>
          </div>
        </div>

        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={onOpenTeamKanban}
            className="pressable inline-flex items-center gap-1.5 rounded-xl bg-[var(--bg-input)] px-3.5 py-2 text-xs font-bold"
          >
            <Users className="h-4 w-4 text-[#D8B26E]" />
            <span>لوحة Kanban الفريق</span>
          </button>
          <button
            type="button"
            onClick={() => setCreateOpen(true)}
            className="pressable inline-flex items-center gap-1.5 rounded-xl bg-[var(--accent-primary)] px-4 py-2 text-xs font-extrabold text-[#0D1321]"
          >
            <Plus className="h-4 w-4" />
            <span>مشروع جديد</span>
          </button>
        </div>
      </div>

      <div className="grid grid-cols-1 gap-6 lg:grid-cols-12">
        {/* Projects List (Master) */}
        <div className="space-y-3 lg:col-span-4">
          {projects.map((proj) => {
            const projItems = activities.filter((a) => a.projectId === proj.id);
            const done = projItems.filter((a) => a.isDone).length;
            const selected = activeProject?.id === proj.id;
            return (
              <button
                key={proj.id}
                type="button"
                onClick={() => setSelectedId(proj.id)}
                className={`pressable ribat-card flex w-full flex-col gap-2 p-4 text-right transition ${
                  selected ? "ring-2 ring-[var(--accent-primary)]" : ""
                }`}
              >
                <div className="flex items-center justify-between">
                  <div className="flex items-center gap-2.5">
                    <span
                      className="h-3.5 w-3.5 rounded-full"
                      style={{ backgroundColor: proj.colorHex }}
                    />
                    <span className="text-sm font-bold">{proj.name}</span>
                  </div>
                  {proj.isTeam && (
                    <span className="rounded-md bg-[#D8B26E]/15 px-2 py-0.5 text-[10px] font-bold text-[#D8B26E]">
                      فريق
                    </span>
                  )}
                </div>
                <p className="line-clamp-2 text-xs text-[var(--text-muted)]">
                  {proj.description || "مشروع في منظومة الرباط"}
                </p>
                <div className="text-[11px] font-semibold text-[var(--text-muted)]">
                  {projItems.length === 0
                    ? "لا مهام بعد"
                    : `${done} / ${projItems.length} مهام منجزة`}
                </div>
              </button>
            );
          })}
        </div>

        {/* Project Details & Accordion Groups (Detail) */}
        <div className="lg:col-span-8">
          {activeProject ? (
            <div className="ribat-card space-y-5 p-6">
              <div className="flex items-start justify-between gap-4 border-b border-[var(--border-hairline)] pb-4">
                <div>
                  <div className="flex items-center gap-2.5">
                    <span
                      className="h-4 w-4 rounded-full"
                      style={{ backgroundColor: activeProject.colorHex }}
                    />
                    <h3 className="text-xl font-extrabold">
                      {activeProject.name}
                    </h3>
                  </div>
                  <p className="mt-1 text-xs text-[var(--text-muted)]">
                    {activeProject.description}
                  </p>
                </div>
                <button
                  type="button"
                  onClick={onOpenAddTask}
                  className="pressable inline-flex items-center gap-1.5 rounded-xl bg-[var(--accent-primary)]/15 px-3.5 py-2 text-xs font-bold text-[var(--accent-primary)]"
                >
                  <Plus className="h-4 w-4" />
                  <span>مهمة للمشروع</span>
                </button>
              </div>

              {activeProject.groups.map((grp) => {
                const grpTasks = projectTasks.filter(
                  (t) => t.groupName === grp.name
                );
                const collapsed = Boolean(collapsedGroups[grp.name]);
                return (
                  <div
                    key={grp.name}
                    className="overflow-hidden rounded-2xl border border-[var(--border-hairline)] bg-[var(--bg-base)]/40"
                  >
                    <button
                      type="button"
                      onClick={() =>
                        setCollapsedGroups((prev) => ({
                          ...prev,
                          [grp.name]: !prev[grp.name],
                        }))
                      }
                      className="flex w-full items-center justify-between px-4 py-3 text-right hover:bg-white/[0.03]"
                    >
                      <span className="text-sm font-bold">{grp.name}</span>
                      <span className="flex items-center gap-2 text-xs text-[var(--text-muted)]">
                        <span>{grpTasks.length} مهام</span>
                        {collapsed ? (
                          <ChevronLeft className="h-4 w-4" />
                        ) : (
                          <ChevronDown className="h-4 w-4" />
                        )}
                      </span>
                    </button>

                    {!collapsed && (
                      <div className="divide-y divide-[var(--border-hairline)] border-t border-[var(--border-hairline)]">
                        {grpTasks.length === 0 ? (
                          <div className="px-4 py-4 text-xs text-[var(--text-muted)]">
                            لا توجد مهام في هذه المجموعة
                          </div>
                        ) : (
                          grpTasks.map((t) => (
                            <button
                              key={t.id}
                              type="button"
                              onClick={() => void onToggleActivity(t.id)}
                              className="flex w-full items-center gap-3 px-4 py-2.5 text-right text-sm hover:bg-white/[0.02]"
                            >
                              {t.isDone ? (
                                <CheckCircle2 className="h-4 w-4 text-[var(--accent-primary)]" />
                              ) : (
                                <Circle className="h-4 w-4 text-[var(--text-muted)]" />
                              )}
                              <span
                                className={
                                  t.isDone
                                    ? "line-through text-[var(--text-muted)]"
                                    : ""
                                }
                              >
                                {t.title}
                              </span>
                            </button>
                          ))
                        )}
                      </div>
                    )}
                  </div>
                );
              })}

              {/* General Tasks in Project */}
              {projectTasks.filter(
                (t) =>
                  !t.groupName ||
                  !activeProject.groups.some((g) => g.name === t.groupName)
              ).length > 0 && (
                <div className="space-y-2">
                  <h4 className="text-xs font-bold text-[var(--text-muted)]">
                    مهام عامة في المشروع
                  </h4>
                  <div className="divide-y divide-[var(--border-hairline)] rounded-2xl border border-[var(--border-hairline)] bg-[var(--bg-base)]/40">
                    {projectTasks
                      .filter(
                        (t) =>
                          !t.groupName ||
                          !activeProject.groups.some(
                            (g) => g.name === t.groupName
                          )
                      )
                      .map((t) => (
                        <button
                          key={t.id}
                          type="button"
                          onClick={() => void onToggleActivity(t.id)}
                          className="flex w-full items-center gap-3 px-4 py-2.5 text-right text-sm"
                        >
                          {t.isDone ? (
                            <CheckCircle2 className="h-4 w-4 text-[var(--accent-primary)]" />
                          ) : (
                            <Circle className="h-4 w-4 text-[var(--text-muted)]" />
                          )}
                          <span>{t.title}</span>
                        </button>
                      ))}
                  </div>
                </div>
              )}
            </div>
          ) : null}
        </div>
      </div>

      {/* Create Project Modal */}
      {createOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4 backdrop-blur-sm"
          onClick={() => setCreateOpen(false)}
        >
          <form
            onSubmit={handleCreate}
            onClick={(e) => e.stopPropagation()}
            className="ribat-glass animate-spring-in w-full max-w-md space-y-4 rounded-[24px] p-6 shadow-2xl"
          >
            <div className="flex items-center justify-between">
              <h3 className="text-lg font-extrabold">إنشاء مشروع جديد</h3>
              <button
                type="button"
                onClick={() => setCreateOpen(false)}
                className="rounded-xl bg-[var(--bg-input)] p-1.5"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            <input
              autoFocus
              type="text"
              value={name}
              onChange={(e) => setName(e.target.value)}
              placeholder="اسم المشروع"
              className="w-full rounded-xl bg-[var(--bg-input)] px-4 py-2.5 text-sm outline-none"
            />
            <input
              type="text"
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              placeholder="وصف مختصر للمشروع"
              className="w-full rounded-xl bg-[var(--bg-input)] px-4 py-2.5 text-xs outline-none"
            />
            <input
              type="text"
              value={groupsText}
              onChange={(e) => setGroupsText(e.target.value)}
              placeholder="المجموعات مفصولة بفاصلة (التخطيط، التنفيذ...)"
              className="w-full rounded-xl bg-[var(--bg-input)] px-4 py-2.5 text-xs outline-none"
            />

            <div className="flex items-center justify-between">
              <div className="flex gap-2">
                {PROJECT_COLORS.map((c) => (
                  <button
                    key={c}
                    type="button"
                    onClick={() => setColorHex(c)}
                    className={`h-6 w-6 rounded-full transition ${
                      colorHex === c ? "ring-2 ring-white scale-110" : ""
                    }`}
                    style={{ backgroundColor: c }}
                  />
                ))}
              </div>
              <button
                type="button"
                onClick={() => setIsTeam((v) => !v)}
                className={`rounded-xl px-3 py-1.5 text-xs font-bold ${
                  isTeam
                    ? "bg-[#D8B26E] text-[#1A1208]"
                    : "bg-[var(--bg-input)] text-[var(--text-muted)]"
                }`}
              >
                {isTeam ? "مشروع فريق" : "مشروع شخصي"}
              </button>
            </div>

            <button
              type="submit"
              disabled={!name.trim()}
              className="pressable w-full rounded-xl bg-[var(--accent-primary)] py-2.5 text-sm font-extrabold text-[#0D1321] disabled:opacity-40"
            >
              إنشاء المشروع
            </button>
          </form>
        </div>
      )}
    </div>
  );
}
