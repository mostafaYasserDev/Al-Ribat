import { useCallback, useEffect, useState } from "react";
import {
  BookOpen,
  Bot,
  Command,
  Compass,
  FolderKanban,
  Moon,
  Settings,
  Sun,
  Timer,
  Users,
} from "lucide-react";

import { tauriBridge } from "../bridge/tauriBridge";
import { AddActivityModal } from "../features/activities/AddActivityModal";
import { AiCoordinatorView } from "../features/ai/AiCoordinatorView";
import { HomeView } from "../features/home/HomeView";
import { ProjectsView } from "../features/projects/ProjectsView";
import { ReflectionsView } from "../features/reflections/ReflectionsView";
import { SettingsView } from "../features/settings/SettingsView";
import { TeamBoardView } from "../features/team/TeamBoardView";
import {
  formatCountdown,
  PRAYER_PHASE_VISUALS,
} from "../shared/prayerVisuals";
import type {
  ActivityItem,
  CreateActivityInput,
  NavTab,
  PrayerOverview,
  PrayerPhase,
  ProjectItem,
  ReflectionItem,
  TeamTaskItem,
  TeamTaskStatus,
  UserLocation,
} from "../types/models";
import { CommandPalette } from "./CommandPalette";

const NAV_ITEMS: { id: NavTab; label: string; icon: typeof Compass }[] = [
  { id: "home", label: "الرباط اليومي", icon: Compass },
  { id: "projects", label: "المشاريع", icon: FolderKanban },
  { id: "team", label: "لوحة الفريق", icon: Users },
  { id: "ai", label: "منسق AI", icon: Bot },
  { id: "reflections", label: "التأملات", icon: BookOpen },
  { id: "settings", label: "الإعدادات", icon: Settings },
];

export function AppShell() {
  const [tab, setTab] = useState<NavTab>("home");
  const [isLight, setIsLight] = useState(false);
  const [paletteOpen, setPaletteOpen] = useState(false);
  const [addActivityOpen, setAddActivityOpen] = useState(false);

  const [overview, setOverview] = useState<PrayerOverview | null>(null);
  const [selectedPhase, setSelectedPhase] = useState<PrayerPhase>("dhuhr");
  const [activities, setActivities] = useState<ActivityItem[]>([]);
  const [projects, setProjects] = useState<ProjectItem[]>([]);
  const [teamTasks, setTeamTasks] = useState<TeamTaskItem[]>([]);
  const [reflections, setReflections] = useState<ReflectionItem[]>([]);
  const [location, setLocation] = useState<UserLocation>({
    cityName: "القاهرة",
    latitude: 30.0444,
    longitude: 31.2357,
    calculationMethod: "egyptian",
    madhab: "shafi",
  });

  const [focusSecondsLeft, setFocusSecondsLeft] = useState(25 * 60);
  const [focusRunning, setFocusRunning] = useState(false);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);

  const refreshAll = useCallback(async () => {
    try {
      const [ov, acts, projs, tTasks, refs, loc] = await Promise.all([
        tauriBridge.getPrayerOverview(),
        tauriBridge.listActivities(),
        tauriBridge.listProjects(),
        tauriBridge.listTeamTasks(),
        tauriBridge.listReflections(),
        tauriBridge.getUserLocation(),
      ]);
      setOverview(ov);
      setSelectedPhase(ov.currentPhase);
      setActivities(acts);
      setProjects(projs);
      setTeamTasks(tTasks);
      setReflections(refs);
      setLocation(loc);
      setErrorMsg(null);
    } catch (err) {
      setErrorMsg(err instanceof Error ? err.message : String(err));
    }
  }, []);

  useEffect(() => {
    void refreshAll();
  }, [refreshAll]);

  useEffect(() => {
    const id = window.setInterval(() => {
      setOverview((prev) =>
        prev
          ? {
              ...prev,
              remainingSeconds: Math.max(0, prev.remainingSeconds - 1),
            }
          : prev
      );
      if (focusRunning) {
        setFocusSecondsLeft((prev) => {
          if (prev <= 1) {
            setFocusRunning(false);
            return 0;
          }
          return prev - 1;
        });
      }
    }, 1000);
    return () => window.clearInterval(id);
  }, [focusRunning]);

  useEffect(() => {
    function onKeyDown(e: KeyboardEvent) {
      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k") {
        e.preventDefault();
        setPaletteOpen((v) => !v);
      } else if (e.key === "Escape") {
        setPaletteOpen(false);
        setAddActivityOpen(false);
      }
    }
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, []);

  useEffect(() => {
    document.documentElement.classList.toggle("light", isLight);
  }, [isLight]);

  async function handleAddActivityFull(input: CreateActivityInput) {
    const item = await tauriBridge.addActivityFull(input);
    setActivities((prev) => [item, ...prev]);
  }

  async function handleToggleActivity(id: string) {
    await tauriBridge.toggleActivity(id);
    setActivities((prev) =>
      prev.map((a) => (a.id === id ? { ...a, isDone: !a.isDone } : a))
    );
  }

  async function handleUpdateProgress(id: string, delta: number) {
    const updated = await tauriBridge.updateActivityProgress(id, delta);
    setActivities((prev) => prev.map((a) => (a.id === id ? updated : a)));
  }

  async function handleDeleteActivity(id: string) {
    await tauriBridge.deleteActivity(id);
    setActivities((prev) => prev.filter((a) => a.id !== id));
  }

  async function handleCreateProject(
    name: string,
    description: string,
    colorHex: string,
    isTeam: boolean,
    groupNames: string[]
  ) {
    const created = await tauriBridge.createProject(
      name,
      description,
      colorHex,
      isTeam,
      groupNames
    );
    setProjects((prev) => [created, ...prev]);
  }

  async function handleAddTeamTask(
    projectId: string,
    title: string,
    assignee: string,
    phase: PrayerPhase
  ) {
    const created = await tauriBridge.addTeamTask(
      projectId,
      title,
      assignee,
      phase
    );
    setTeamTasks((prev) => [created, ...prev]);
  }

  async function handleMoveTeamTask(id: string, status: TeamTaskStatus) {
    await tauriBridge.moveTeamTask(id, status);
    setTeamTasks((prev) =>
      prev.map((t) => (t.id === id ? { ...t, status } : t))
    );
  }

  async function handleAddReflection(
    dateStr: string,
    mood: string,
    content: string
  ) {
    const created = await tauriBridge.addReflection(dateStr, mood, content);
    setReflections((prev) => [created, ...prev]);
  }

  async function handleDetectAuto() {
    const loc = await tauriBridge.detectLocationAuto();
    const ov = await tauriBridge.getPrayerOverview();
    setLocation(loc);
    setOverview(ov);
    setSelectedPhase(ov.currentPhase);
  }

  async function handleSelectLocation(city: string, lat: number, lon: number) {
    const loc = await tauriBridge.setUserLocation(city, lat, lon, true);
    const ov = await tauriBridge.getPrayerOverview();
    setLocation(loc);
    setOverview(ov);
    setSelectedPhase(ov.currentPhase);
  }

  async function handleUpdatePrayerConfig(method: string, madhab: string) {
    const loc = await tauriBridge.setPrayerConfig(method, madhab);
    const ov = await tauriBridge.getPrayerOverview();
    setLocation(loc);
    setOverview(ov);
  }

  const currentVisual = overview
    ? PRAYER_PHASE_VISUALS[overview.currentPhase]
    : PRAYER_PHASE_VISUALS.dhuhr;

  return (
    <div className="flex h-screen w-screen overflow-hidden bg-[var(--bg-base)] text-[var(--text-primary)]">
      {/* Persistent RTL Sidebar */}
      <aside className="flex w-72 shrink-0 flex-col justify-between border-l border-[var(--border-hairline)] bg-[var(--bg-card)]/70 p-4 backdrop-blur-xl">
        <div className="space-y-5">
          <div className="flex items-center justify-between px-1">
            <div>
              <h1 className="text-xl font-extrabold tracking-tight">الرباط</h1>
              <p className="text-[11px] text-[var(--text-muted)]">
                منظومة الإنتاجية حول الصلاة
              </p>
            </div>
            <button
              type="button"
              onClick={() => setIsLight((v) => !v)}
              title="تبديل المظهر"
              className="pressable rounded-xl bg-[var(--bg-input)] p-2 text-[var(--text-muted)] hover:text-[var(--text-primary)]"
            >
              {isLight ? (
                <Moon className="h-4 w-4" />
              ) : (
                <Sun className="h-4 w-4" />
              )}
            </button>
          </div>

          {overview && (
            <div
              className="rounded-2xl p-3.5 shadow-md"
              style={{
                background: isLight
                  ? `linear-gradient(135deg, ${currentVisual.lightFrom}, ${currentVisual.lightTo})`
                  : `linear-gradient(135deg, ${currentVisual.darkFrom}, ${currentVisual.darkTo})`,
                color: isLight ? "#142018" : "#FFFFFF",
              }}
            >
              <div className="flex items-center justify-between text-[11px] opacity-80">
                <span>الصلاة القادمة: {overview.nextPhaseArabic}</span>
                <span>{overview.cityName}</span>
              </div>
              <div
                className="mt-1 font-mono text-xl font-bold"
                style={{ color: isLight ? "#1F6F4A" : "#76C893" }}
              >
                {formatCountdown(overview.remainingSeconds)}
              </div>
            </div>
          )}

          <button
            type="button"
            onClick={() => setPaletteOpen(true)}
            className="pressable flex w-full items-center justify-between rounded-xl bg-[var(--bg-input)] px-3.5 py-2.5 text-xs text-[var(--text-muted)] hover:text-[var(--text-primary)]"
          >
            <span className="flex items-center gap-2">
              <Command className="h-3.5 w-3.5" />
              <span>بحث أو أمر سريع...</span>
            </span>
            <kbd className="rounded bg-[var(--bg-elevated)] px-1.5 py-0.5 text-[10px]">
              Ctrl+K
            </kbd>
          </button>

          <nav className="space-y-1">
            {NAV_ITEMS.map((item) => {
              const Icon = item.icon;
              const active = tab === item.id;
              return (
                <button
                  key={item.id}
                  type="button"
                  onClick={() => setTab(item.id)}
                  className={`pressable flex w-full items-center gap-3 rounded-xl px-3.5 py-2.5 text-sm font-semibold transition ${
                    active
                      ? "bg-[var(--accent-primary)]/16 text-[var(--accent-primary)]"
                      : "text-[var(--text-muted)] hover:bg-white/[0.04] hover:text-[var(--text-primary)]"
                  }`}
                >
                  <Icon className="h-4 w-4 shrink-0" />
                  <span>{item.label}</span>
                </button>
              );
            })}
          </nav>
        </div>

        <div className="ribat-card flex items-center justify-between p-3">
          <div className="flex items-center gap-2.5">
            <div className="flex h-8 w-8 items-center justify-center rounded-xl bg-[#76C893]/15 text-[#76C893]">
              <Timer className="h-4 w-4" />
            </div>
            <div>
              <div className="text-[11px] text-[var(--text-muted)]">
                مؤقت التركيز
              </div>
              <div className="font-mono text-sm font-bold">
                {formatCountdown(focusSecondsLeft)}
              </div>
            </div>
          </div>
          <button
            type="button"
            onClick={() => setFocusRunning((r) => !r)}
            className="pressable rounded-lg bg-[var(--accent-primary)] px-3 py-1 text-xs font-bold text-[#0D1321]"
          >
            {focusRunning ? "إيقاف" : "ابدأ"}
          </button>
        </div>
      </aside>

      <main className="flex-1 overflow-y-auto px-8 py-6">
        {errorMsg && (
          <div className="mb-4 rounded-xl bg-red-500/12 px-4 py-3 text-xs text-red-300">
            {errorMsg}
          </div>
        )}

        {tab === "home" && overview && (
          <HomeView
            overview={overview}
            selectedPhase={selectedPhase}
            isLight={isLight}
            onSelectPhase={setSelectedPhase}
            activities={activities}
            teamTasks={teamTasks}
            onOpenAddModal={() => setAddActivityOpen(true)}
            onToggleActivity={handleToggleActivity}
            onUpdateProgress={handleUpdateProgress}
            onDeleteActivity={handleDeleteActivity}
            focusSecondsLeft={focusSecondsLeft}
            focusRunning={focusRunning}
            onToggleFocus={() => setFocusRunning((r) => !r)}
            onResetFocus={(m) => {
              setFocusRunning(false);
              setFocusSecondsLeft(m * 60);
            }}
            onOpenTeam={() => setTab("team")}
          />
        )}

        {tab === "projects" && (
          <ProjectsView
            projects={projects}
            activities={activities}
            onCreateProject={handleCreateProject}
            onToggleActivity={handleToggleActivity}
            onOpenAddTask={() => setAddActivityOpen(true)}
            onOpenTeamKanban={() => setTab("team")}
          />
        )}

        {tab === "team" && (
          <TeamBoardView
            projects={projects}
            tasks={teamTasks}
            onAddTask={handleAddTeamTask}
            onMoveTask={handleMoveTeamTask}
          />
        )}

        {tab === "ai" && (
          <AiCoordinatorView activities={activities} teamTasks={teamTasks} />
        )}

        {tab === "reflections" && (
          <ReflectionsView
            reflections={reflections}
            onAddReflection={handleAddReflection}
          />
        )}

        {tab === "settings" && (
          <SettingsView
            location={location}
            isLight={isLight}
            onToggleTheme={() => setIsLight((v) => !v)}
            onDetectAuto={handleDetectAuto}
            onSearchCities={tauriBridge.searchCities}
            onSelectLocation={handleSelectLocation}
            onUpdatePrayerConfig={handleUpdatePrayerConfig}
          />
        )}
      </main>

      <AddActivityModal
        open={addActivityOpen}
        defaultPhase={selectedPhase}
        projects={projects}
        onClose={() => setAddActivityOpen(false)}
        onSubmit={handleAddActivityFull}
      />

      <CommandPalette
        open={paletteOpen}
        onClose={() => setPaletteOpen(false)}
        onNavigate={setTab}
        onToggleFocus={() => setFocusRunning((r) => !r)}
        onToggleTheme={() => setIsLight((v) => !v)}
      />
    </div>
  );
}
