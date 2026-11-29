import { invoke } from "@tauri-apps/api/core";

import type {
  ActivityItem,
  PrayerOverview,
  PrayerPhase,
  ProjectItem,
  ReflectionItem,
  TeamTaskItem,
  TeamTaskStatus,
  UserLocation,
} from "../types/models";

function isTauriRuntime(): boolean {
  return typeof window !== "undefined" && "__TAURI_INTERNALS__" in window;
}

export const tauriBridge = {
  async getPrayerOverview(): Promise<PrayerOverview> {
    if (!isTauriRuntime()) {
      throw new Error("Tauri runtime unavailable");
    }
    return invoke<PrayerOverview>("get_prayer_overview");
  },

  async getUserLocation(): Promise<UserLocation> {
    return invoke<UserLocation>("get_user_location");
  },

  async setUserLocation(
    cityName: string,
    latitude: number,
    longitude: number
  ): Promise<void> {
    return invoke("set_user_location", { cityName, latitude, longitude });
  },

  async listActivities(): Promise<ActivityItem[]> {
    return invoke<ActivityItem[]>("list_activities");
  },

  async addActivity(
    title: string,
    phase: PrayerPhase,
    kind: "task" | "habit"
  ): Promise<ActivityItem> {
    return invoke<ActivityItem>("add_activity", { title, phase, kind });
  },

  async toggleActivity(id: string): Promise<void> {
    return invoke("toggle_activity", { id });
  },

  async deleteActivity(id: string): Promise<void> {
    return invoke("delete_activity", { id });
  },

  async listProjects(): Promise<ProjectItem[]> {
    return invoke<ProjectItem[]>("list_projects");
  },

  async listTeamTasks(): Promise<TeamTaskItem[]> {
    return invoke<TeamTaskItem[]>("list_team_tasks");
  },

  async addTeamTask(
    projectId: string,
    title: string,
    assignee: string,
    phase: PrayerPhase
  ): Promise<TeamTaskItem> {
    return invoke<TeamTaskItem>("add_team_task", {
      projectId,
      title,
      assignee,
      phase,
    });
  },

  async moveTeamTask(id: string, status: TeamTaskStatus): Promise<void> {
    return invoke("move_team_task", { id, status });
  },

  async listReflections(): Promise<ReflectionItem[]> {
    return invoke<ReflectionItem[]>("list_reflections");
  },

  async addReflection(
    dateStr: string,
    mood: string,
    content: string
  ): Promise<ReflectionItem> {
    return invoke<ReflectionItem>("add_reflection", {
      dateStr,
      mood,
      content,
    });
  },
};
