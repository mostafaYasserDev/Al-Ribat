pub mod commands;
pub mod crypto;
pub mod db;
pub mod desktop;
pub mod error;
pub mod prayer;

use tauri::Manager;

use crate::db::DatabaseState;

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
        .setup(|app| {
            let data_dir = app.path().app_data_dir()?;
            std::fs::create_dir_all(&data_dir)?;
            let db_path = data_dir.join("al_ribat.db");
            let db_state =
                DatabaseState::open(&db_path).map_err(|e| std::io::Error::other(e.to_string()))?;
            app.manage(db_state);

            if let Err(err) = desktop::tray::setup_tray(app.handle()) {
                eprintln!("Tray setup warning: {err}");
            }
            Ok(())
        })
        .invoke_handler(tauri::generate_handler![
            commands::get_prayer_overview,
            commands::set_user_location,
            commands::set_prayer_config,
            commands::get_user_location,
            commands::detect_location_auto,
            commands::search_cities,
            commands::list_activities,
            commands::add_activity_full,
            commands::toggle_activity,
            commands::update_activity_progress,
            commands::delete_activity,
            commands::list_projects,
            commands::create_project,
            commands::list_team_tasks,
            commands::add_team_task,
            commands::move_team_task,
            commands::list_reflections,
            commands::add_reflection,
        ])
        .run(tauri::generate_context!())
        .expect("failed to run Al-Ribat Desktop");
}
