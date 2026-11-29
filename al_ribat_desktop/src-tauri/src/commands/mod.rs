use tauri::State;

use crate::db::{
    ActivityItem, DatabaseState, ProjectItem, ReflectionItem, TeamTaskItem, UserLocation,
};
use crate::prayer::{compute_prayer_overview, PrayerOverview};

#[tauri::command]
pub fn get_prayer_overview(db: State<'_, DatabaseState>) -> Result<PrayerOverview, String> {
    let loc = db.get_location().map_err(String::from)?;
    compute_prayer_overview(loc.latitude, loc.longitude, &loc.city_name).map_err(String::from)
}

#[tauri::command]
pub fn set_user_location(
    db: State<'_, DatabaseState>,
    city_name: String,
    latitude: f64,
    longitude: f64,
) -> Result<(), String> {
    db.set_location(&city_name, latitude, longitude)
        .map_err(String::from)
}

#[tauri::command]
pub fn get_user_location(db: State<'_, DatabaseState>) -> Result<UserLocation, String> {
    db.get_location().map_err(String::from)
}

#[tauri::command]
pub fn list_activities(db: State<'_, DatabaseState>) -> Result<Vec<ActivityItem>, String> {
    db.list_activities().map_err(String::from)
}

#[tauri::command]
pub fn add_activity(
    db: State<'_, DatabaseState>,
    title: String,
    phase: String,
    kind: String,
) -> Result<ActivityItem, String> {
    db.add_activity(&title, &phase, &kind).map_err(String::from)
}

#[tauri::command]
pub fn toggle_activity(db: State<'_, DatabaseState>, id: String) -> Result<(), String> {
    db.toggle_activity(&id).map_err(String::from)
}

#[tauri::command]
pub fn delete_activity(db: State<'_, DatabaseState>, id: String) -> Result<(), String> {
    db.delete_activity(&id).map_err(String::from)
}

#[tauri::command]
pub fn list_projects(db: State<'_, DatabaseState>) -> Result<Vec<ProjectItem>, String> {
    db.list_projects().map_err(String::from)
}

#[tauri::command]
pub fn list_team_tasks(db: State<'_, DatabaseState>) -> Result<Vec<TeamTaskItem>, String> {
    db.list_team_tasks().map_err(String::from)
}

#[tauri::command]
pub fn add_team_task(
    db: State<'_, DatabaseState>,
    project_id: String,
    title: String,
    assignee: String,
    phase: String,
) -> Result<TeamTaskItem, String> {
    db.add_team_task(&project_id, &title, &assignee, &phase)
        .map_err(String::from)
}

#[tauri::command]
pub fn move_team_task(
    db: State<'_, DatabaseState>,
    id: String,
    status: String,
) -> Result<(), String> {
    db.move_team_task(&id, &status).map_err(String::from)
}

#[tauri::command]
pub fn list_reflections(db: State<'_, DatabaseState>) -> Result<Vec<ReflectionItem>, String> {
    db.list_reflections().map_err(String::from)
}

#[tauri::command]
pub fn add_reflection(
    db: State<'_, DatabaseState>,
    date_str: String,
    mood: String,
    content: String,
) -> Result<ReflectionItem, String> {
    db.add_reflection(&date_str, &mood, &content)
        .map_err(String::from)
}
