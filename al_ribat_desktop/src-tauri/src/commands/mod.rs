use tauri::State;

use crate::db::{
    ActivityItem, CreateActivityInput, DatabaseState, ProjectItem, ReflectionItem, TeamTaskItem,
    UserLocation,
};
use crate::prayer::{
    compute_prayer_overview, detect_location_auto as detect_loc_impl,
    search_cities as search_cities_impl, CalculationMethodId, CitySearchResult, MadhabId,
    PrayerOverview,
};

#[tauri::command]
pub fn get_prayer_overview(db: State<'_, DatabaseState>) -> Result<PrayerOverview, String> {
    let loc = db.get_location().map_err(String::from)?;
    let method = CalculationMethodId::from_str_id(&loc.calculation_method);
    let madhab = MadhabId::from_str_id(&loc.madhab);
    compute_prayer_overview(loc.latitude, loc.longitude, &loc.city_name, method, madhab)
        .map_err(String::from)
}

#[tauri::command]
pub fn set_user_location(
    db: State<'_, DatabaseState>,
    city_name: String,
    latitude: f64,
    longitude: f64,
    auto_infer_method: Option<bool>,
) -> Result<UserLocation, String> {
    db.set_location(
        &city_name,
        latitude,
        longitude,
        auto_infer_method.unwrap_or(true),
    )
    .map_err(String::from)
}

#[tauri::command]
pub fn set_prayer_config(
    db: State<'_, DatabaseState>,
    calculation_method: String,
    madhab: String,
) -> Result<UserLocation, String> {
    db.set_prayer_config(&calculation_method, &madhab)
        .map_err(String::from)
}

#[tauri::command]
pub fn get_user_location(db: State<'_, DatabaseState>) -> Result<UserLocation, String> {
    db.get_location().map_err(String::from)
}

#[tauri::command]
pub async fn detect_location_auto(db: State<'_, DatabaseState>) -> Result<UserLocation, String> {
    let detected = detect_loc_impl().await.map_err(String::from)?;
    db.set_location(&detected.name, detected.latitude, detected.longitude, true)
        .map_err(String::from)
}

#[tauri::command]
pub async fn search_cities(query: String) -> Result<Vec<CitySearchResult>, String> {
    search_cities_impl(&query).await.map_err(String::from)
}

#[tauri::command]
pub fn list_activities(db: State<'_, DatabaseState>) -> Result<Vec<ActivityItem>, String> {
    db.list_activities().map_err(String::from)
}

#[tauri::command]
pub fn add_activity_full(
    db: State<'_, DatabaseState>,
    input: CreateActivityInput,
) -> Result<ActivityItem, String> {
    db.add_activity_full(input).map_err(String::from)
}

#[tauri::command]
pub fn toggle_activity(db: State<'_, DatabaseState>, id: String) -> Result<(), String> {
    db.toggle_activity(&id).map_err(String::from)
}

#[tauri::command]
pub fn update_activity_progress(
    db: State<'_, DatabaseState>,
    id: String,
    delta: f64,
) -> Result<ActivityItem, String> {
    db.update_activity_progress(&id, delta)
        .map_err(String::from)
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
pub fn create_project(
    db: State<'_, DatabaseState>,
    name: String,
    description: String,
    color_hex: String,
    is_team: bool,
    group_names: Vec<String>,
) -> Result<ProjectItem, String> {
    db.create_project(&name, &description, &color_hex, is_team, group_names)
        .map_err(String::from)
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
