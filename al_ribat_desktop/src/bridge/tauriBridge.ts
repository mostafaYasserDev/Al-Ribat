import { invoke } from "@tauri-apps/api/core";

import type {
  ActivityItem,
  CitySearchResult,
  CreateActivityInput,
  PrayerOverview,
  PrayerPhase,
  ProjectItem,
  ReflectionItem,
  TeamTaskItem,
  TeamTaskStatus,
  UserLocation,
} from "../types/models";

export const tauriBridge = {
  async getPrayerOverview(): Promise<PrayerOverview> {
    return invoke<PrayerOverview>("get_prayer_overview");
  },

  async getUserLocation(): Promise<UserLocation> {
    return invoke<UserLocation>("get_user_location");
  },

  async setUserLocation(
    cityName: string,
    latitude: number,
    longitude: number,
    autoInferMethod = true
  ): Promise<UserLocation> {
    return invoke<UserLocation>("set_user_location", {
      cityName,
      latitude,
      longitude,
      autoInferMethod,
    });
  },

  async setPrayerConfig(
    calculationMethod: string,
    madhab: string
  ): Promise<UserLocation> {
    return invoke<UserLocation>("set_prayer_config", {
      calculationMethod,
      madhab,
    });
  },

  async detectLocationAuto(): Promise<UserLocation> {
    return invoke<UserLocation>("detect_location_auto");
  },

  async searchCities(query: string): Promise<CitySearchResult[]> {
    return invoke<CitySearchResult[]>("search_cities", { query });
  },

  async listActivities(): Promise<ActivityItem[]> {
    return invoke<ActivityItem[]>("list_activities");
  },

  async addActivityFull(input: CreateActivityInput): Promise<ActivityItem> {
    return invoke<ActivityItem>("add_activity_full", { input });
  },

  async toggleActivity(id: string): Promise<void> {
    return invoke("toggle_activity", { id });
  },

  async updateActivityProgress(
    id: string,
    delta: number
  ): Promise<ActivityItem> {
    return invoke<ActivityItem>("update_activity_progress", { id, delta });
  },

  async deleteActivity(id: string): Promise<void> {
    return invoke("delete_activity", { id });
  },

  async listProjects(): Promise<ProjectItem[]> {
    return invoke<ProjectItem[]>("list_projects");
  },

  async createProject(
    name: string,
    description: string,
    colorHex: string,
    isTeam: boolean,
    groupNames: string[]
  ): Promise<ProjectItem> {
    return invoke<ProjectItem>("create_project", {
      name,
      description,
      colorHex,
      isTeam,
      groupNames,
    });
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
