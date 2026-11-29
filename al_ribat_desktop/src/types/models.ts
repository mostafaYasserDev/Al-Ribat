export type PrayerPhase = "fajr" | "dhuhr" | "asr" | "maghrib" | "isha";

export interface PrayerEntry {
  phase: PrayerPhase;
  arabicName: string;
  timestampMs: number;
  formattedTime: string;
  shortTime: string;
  spanLabel: string;
}

export interface PrayerOverview {
  cityName: string;
  calculationMethod: string;
  madhab: string;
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

export type ActivityType = "beforePrayer" | "afterPrayer" | "independent";
export type ActivityRepetition = "once" | "daily" | "weekly" | "monthly" | "open";

export interface ActivityItem {
  id: string;
  title: string;
  description: string | null;
  activityType: ActivityType;
  linkedPrayer: PrayerPhase | null;
  repetition: ActivityRepetition;
  repeatDays: number[];
  targetDate: string | null;
  isMeasurable: boolean;
  targetGoal: number | null;
  goalUnit: string | null;
  progress: number;
  isDone: boolean;
  projectId: string | null;
  groupName: string | null;
  updatedAtMs: number;
}

export interface CreateActivityInput {
  title: string;
  description: string | null;
  activityType: ActivityType;
  linkedPrayer: PrayerPhase | null;
  repetition: ActivityRepetition;
  repeatDays: number[];
  targetDate: string | null;
  isMeasurable: boolean;
  targetGoal: number | null;
  goalUnit: string | null;
  projectId: string | null;
  groupName: string | null;
}

export interface ProjectGroupInfo {
  name: string;
  description: string | null;
}

export interface ProjectItem {
  id: string;
  name: string;
  description: string;
  colorHex: string;
  isTeam: boolean;
  workspacePath: string | null;
  groups: ProjectGroupInfo[];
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
  calculationMethod: string;
  madhab: string;
}

export interface CitySearchResult {
  name: string;
  country: string;
  latitude: number;
  longitude: number;
}

export type NavTab =
  | "home"
  | "projects"
  | "team"
  | "ai"
  | "reflections"
  | "settings";
