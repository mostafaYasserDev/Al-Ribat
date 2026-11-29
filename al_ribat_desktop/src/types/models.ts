export type PrayerPhase = "fajr" | "dhuhr" | "asr" | "maghrib" | "isha";

export interface PrayerEntry {
  phase: PrayerPhase;
  arabicName: string;
  timestampMs: number;
  formattedTime: string;
  spanLabel: string;
}

export interface PrayerOverview {
  cityName: string;
  currentPhase: PrayerPhase;
  currentPhaseArabic: string;
  nextPhase: PrayerPhase;
  nextPhaseArabic: string;
  nextPrayerTimestampMs: number;
  remainingSeconds: number;
  progress: number;
  spanLabel: string;
  prayers: PrayerEntry[];
}

export interface ActivityItem {
  id: string;
  title: string;
  phase: PrayerPhase;
  kind: "task" | "habit";
  isDone: boolean;
  projectId: string | null;
  updatedAtMs: number;
}

export interface ProjectItem {
  id: string;
  name: string;
  description: string;
  colorHex: string;
  isTeam: boolean;
  workspacePath: string | null;
  updatedAtMs: number;
}

export type TeamTaskStatus = "todo" | "doing" | "review" | "done";

export interface TeamTaskItem {
  id: string;
  projectId: string;
  title: string;
  assignee: string;
  status: TeamTaskStatus;
  phase: PrayerPhase;
  updatedAtMs: number;
}

export interface ReflectionItem {
  id: string;
  dateStr: string;
  mood: string;
  content: string;
  updatedAtMs: number;
}

export interface UserLocation {
  cityName: string;
  latitude: number;
  longitude: number;
}

export type NavTab =
  | "home"
  | "team"
  | "focus"
  | "reflections"
  | "ai"
  | "settings";
