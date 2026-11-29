use std::path::Path;
use std::sync::Mutex;

use chrono::Utc;
use rusqlite::{params, Connection};
use serde::{Deserialize, Serialize};
use uuid::Uuid;

use crate::error::AppError;

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ActivityItem {
    pub id: String,
    pub title: String,
    pub phase: String,
    pub kind: String,
    pub is_done: bool,
    pub project_id: Option<String>,
    pub updated_at_ms: i64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ProjectItem {
    pub id: String,
    pub name: String,
    pub description: String,
    pub color_hex: String,
    pub is_team: bool,
    pub workspace_path: Option<String>,
    pub updated_at_ms: i64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct TeamTaskItem {
    pub id: String,
    pub project_id: String,
    pub title: String,
    pub assignee: String,
    pub status: String,
    pub phase: String,
    pub updated_at_ms: i64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ReflectionItem {
    pub id: String,
    pub date_str: String,
    pub mood: String,
    pub content: String,
    pub updated_at_ms: i64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct UserLocation {
    pub city_name: String,
    pub latitude: f64,
    pub longitude: f64,
}

pub struct DatabaseState {
    conn: Mutex<Connection>,
}

impl DatabaseState {
    pub fn open(path: &Path) -> Result<Self, AppError> {
        let conn = Connection::open(path)?;
        conn.execute_batch(
            "
            PRAGMA journal_mode = WAL;
            CREATE TABLE IF NOT EXISTS activities (
                id TEXT PRIMARY KEY,
                title TEXT NOT NULL,
                phase TEXT NOT NULL,
                kind TEXT NOT NULL,
                is_done INTEGER NOT NULL DEFAULT 0,
                project_id TEXT,
                updated_at_ms INTEGER NOT NULL
            );
            CREATE TABLE IF NOT EXISTS projects (
                id TEXT PRIMARY KEY,
                name TEXT NOT NULL,
                description TEXT NOT NULL,
                color_hex TEXT NOT NULL,
                is_team INTEGER NOT NULL DEFAULT 0,
                workspace_path TEXT,
                updated_at_ms INTEGER NOT NULL
            );
            CREATE TABLE IF NOT EXISTS team_tasks (
                id TEXT PRIMARY KEY,
                project_id TEXT NOT NULL,
                title TEXT NOT NULL,
                assignee TEXT NOT NULL,
                status TEXT NOT NULL,
                phase TEXT NOT NULL,
                updated_at_ms INTEGER NOT NULL
            );
            CREATE TABLE IF NOT EXISTS reflections (
                id TEXT PRIMARY KEY,
                date_str TEXT NOT NULL,
                mood TEXT NOT NULL,
                content TEXT NOT NULL,
                updated_at_ms INTEGER NOT NULL
            );
            CREATE TABLE IF NOT EXISTS settings (
                key TEXT PRIMARY KEY,
                value TEXT NOT NULL
            );
            ",
        )?;

        let state = Self {
            conn: Mutex::new(conn),
        };
        state.seed_if_empty()?;
        Ok(state)
    }

    fn seed_if_empty(&self) -> Result<(), AppError> {
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;

        let count: i64 = conn.query_row("SELECT COUNT(*) FROM activities", [], |r| r.get(0))?;
        if count > 0 {
            return Ok(());
        }

        let now = Utc::now().timestamp_millis();
        let proj_id = Uuid::new_v4().to_string();

        conn.execute(
            "INSERT INTO projects (id, name, description, color_hex, is_team, workspace_path, updated_at_ms)
             VALUES (?1, ?2, ?3, ?4, 1, NULL, ?5)",
            params![
                proj_id,
                "منظومة الرباط — الفريق",
                "مساحة عمل مشتركة لتطوير المنظومة وتنسيق المهام حول أوقات الصلاة",
                "#76C893",
                now
            ],
        )?;

        let seed_activities = [
            ("أذكار الصباح وورد القرآن", "fajr", "habit", 1),
            ("مراجعة خطة العمل اليومية", "fajr", "task", 0),
            ("جلسة عمل عميق — تطوير النواة", "dhuhr", "task", 0),
            ("قراءة ١٥ صفحة تقنية", "asr", "habit", 0),
            ("أذكار المساء وتقييم اليوم", "maghrib", "habit", 0),
            ("مراجعة مهام الفريق قبل النوم", "isha", "task", 0),
        ];

        for (title, phase, kind, done) in seed_activities {
            conn.execute(
                "INSERT INTO activities (id, title, phase, kind, is_done, project_id, updated_at_ms)
                 VALUES (?1, ?2, ?3, ?4, ?5, NULL, ?6)",
                params![Uuid::new_v4().to_string(), title, phase, kind, done, now],
            )?;
        }

        let seed_team = [
            ("تصميم واجهة الرباط لسطح المكتب", "مصطفى", "doing", "dhuhr"),
            ("تفعيل التشفير E2EE للمزامنة", "أحمد", "review", "asr"),
            (
                "تجهيز حزم Linux و Windows",
                "فريق البناء",
                "todo",
                "maghrib",
            ),
            ("اختبار حساب أوقات الصلاة", "مصطفى", "done", "fajr"),
        ];

        for (title, assignee, status, phase) in seed_team {
            conn.execute(
                "INSERT INTO team_tasks (id, project_id, title, assignee, status, phase, updated_at_ms)
                 VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7)",
                params![
                    Uuid::new_v4().to_string(),
                    proj_id,
                    title,
                    assignee,
                    status,
                    phase,
                    now
                ],
            )?;
        }

        conn.execute(
            "INSERT OR IGNORE INTO settings (key, value) VALUES ('city_name', 'القاهرة'), ('latitude', '30.0444'), ('longitude', '31.2357')",
            [],
        )?;

        Ok(())
    }

    pub fn list_activities(&self) -> Result<Vec<ActivityItem>, AppError> {
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        let mut stmt = conn.prepare(
            "SELECT id, title, phase, kind, is_done, project_id, updated_at_ms FROM activities ORDER BY is_done ASC, updated_at_ms DESC",
        )?;
        let rows = stmt.query_map([], |row| {
            Ok(ActivityItem {
                id: row.get(0)?,
                title: row.get(1)?,
                phase: row.get(2)?,
                kind: row.get(3)?,
                is_done: row.get::<_, i64>(4)? != 0,
                project_id: row.get(5)?,
                updated_at_ms: row.get(6)?,
            })
        })?;
        rows.collect::<Result<Vec<_>, _>>().map_err(Into::into)
    }

    pub fn add_activity(
        &self,
        title: &str,
        phase: &str,
        kind: &str,
    ) -> Result<ActivityItem, AppError> {
        let item = ActivityItem {
            id: Uuid::new_v4().to_string(),
            title: title.trim().to_string(),
            phase: phase.to_string(),
            kind: kind.to_string(),
            is_done: false,
            project_id: None,
            updated_at_ms: Utc::now().timestamp_millis(),
        };
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        conn.execute(
            "INSERT INTO activities (id, title, phase, kind, is_done, project_id, updated_at_ms)
             VALUES (?1, ?2, ?3, ?4, 0, NULL, ?5)",
            params![
                item.id,
                item.title,
                item.phase,
                item.kind,
                item.updated_at_ms
            ],
        )?;
        Ok(item)
    }

    pub fn toggle_activity(&self, id: &str) -> Result<(), AppError> {
        let now = Utc::now().timestamp_millis();
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        conn.execute(
            "UPDATE activities SET is_done = CASE WHEN is_done = 0 THEN 1 ELSE 0 END, updated_at_ms = ?2 WHERE id = ?1",
            params![id, now],
        )?;
        Ok(())
    }

    pub fn delete_activity(&self, id: &str) -> Result<(), AppError> {
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        conn.execute("DELETE FROM activities WHERE id = ?1", params![id])?;
        Ok(())
    }

    pub fn list_projects(&self) -> Result<Vec<ProjectItem>, AppError> {
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        let mut stmt = conn.prepare(
            "SELECT id, name, description, color_hex, is_team, workspace_path, updated_at_ms FROM projects ORDER BY updated_at_ms DESC",
        )?;
        let rows = stmt.query_map([], |row| {
            Ok(ProjectItem {
                id: row.get(0)?,
                name: row.get(1)?,
                description: row.get(2)?,
                color_hex: row.get(3)?,
                is_team: row.get::<_, i64>(4)? != 0,
                workspace_path: row.get(5)?,
                updated_at_ms: row.get(6)?,
            })
        })?;
        rows.collect::<Result<Vec<_>, _>>().map_err(Into::into)
    }

    pub fn list_team_tasks(&self) -> Result<Vec<TeamTaskItem>, AppError> {
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        let mut stmt = conn.prepare(
            "SELECT id, project_id, title, assignee, status, phase, updated_at_ms FROM team_tasks ORDER BY updated_at_ms DESC",
        )?;
        let rows = stmt.query_map([], |row| {
            Ok(TeamTaskItem {
                id: row.get(0)?,
                project_id: row.get(1)?,
                title: row.get(2)?,
                assignee: row.get(3)?,
                status: row.get(4)?,
                phase: row.get(5)?,
                updated_at_ms: row.get(6)?,
            })
        })?;
        rows.collect::<Result<Vec<_>, _>>().map_err(Into::into)
    }

    pub fn move_team_task(&self, id: &str, status: &str) -> Result<(), AppError> {
        let now = Utc::now().timestamp_millis();
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        conn.execute(
            "UPDATE team_tasks SET status = ?2, updated_at_ms = ?3 WHERE id = ?1",
            params![id, status, now],
        )?;
        Ok(())
    }

    pub fn add_team_task(
        &self,
        project_id: &str,
        title: &str,
        assignee: &str,
        phase: &str,
    ) -> Result<TeamTaskItem, AppError> {
        let item = TeamTaskItem {
            id: Uuid::new_v4().to_string(),
            project_id: project_id.to_string(),
            title: title.trim().to_string(),
            assignee: assignee.trim().to_string(),
            status: "todo".to_string(),
            phase: phase.to_string(),
            updated_at_ms: Utc::now().timestamp_millis(),
        };
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        conn.execute(
            "INSERT INTO team_tasks (id, project_id, title, assignee, status, phase, updated_at_ms)
             VALUES (?1, ?2, ?3, ?4, 'todo', ?5, ?6)",
            params![
                item.id,
                item.project_id,
                item.title,
                item.assignee,
                item.phase,
                item.updated_at_ms
            ],
        )?;
        Ok(item)
    }

    pub fn list_reflections(&self) -> Result<Vec<ReflectionItem>, AppError> {
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        let mut stmt = conn.prepare(
            "SELECT id, date_str, mood, content, updated_at_ms FROM reflections ORDER BY updated_at_ms DESC",
        )?;
        let rows = stmt.query_map([], |row| {
            Ok(ReflectionItem {
                id: row.get(0)?,
                date_str: row.get(1)?,
                mood: row.get(2)?,
                content: row.get(3)?,
                updated_at_ms: row.get(4)?,
            })
        })?;
        rows.collect::<Result<Vec<_>, _>>().map_err(Into::into)
    }

    pub fn add_reflection(
        &self,
        date_str: &str,
        mood: &str,
        content: &str,
    ) -> Result<ReflectionItem, AppError> {
        let item = ReflectionItem {
            id: Uuid::new_v4().to_string(),
            date_str: date_str.to_string(),
            mood: mood.to_string(),
            content: content.trim().to_string(),
            updated_at_ms: Utc::now().timestamp_millis(),
        };
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        conn.execute(
            "INSERT INTO reflections (id, date_str, mood, content, updated_at_ms)
             VALUES (?1, ?2, ?3, ?4, ?5)",
            params![
                item.id,
                item.date_str,
                item.mood,
                item.content,
                item.updated_at_ms
            ],
        )?;
        Ok(item)
    }

    pub fn get_location(&self) -> Result<UserLocation, AppError> {
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        let city: String = conn
            .query_row(
                "SELECT value FROM settings WHERE key = 'city_name'",
                [],
                |r| r.get(0),
            )
            .unwrap_or_else(|_| "القاهرة".to_string());
        let lat: f64 = conn
            .query_row(
                "SELECT value FROM settings WHERE key = 'latitude'",
                [],
                |r| r.get::<_, String>(0),
            )
            .ok()
            .and_then(|v| v.parse().ok())
            .unwrap_or(30.0444);
        let lon: f64 = conn
            .query_row(
                "SELECT value FROM settings WHERE key = 'longitude'",
                [],
                |r| r.get::<_, String>(0),
            )
            .ok()
            .and_then(|v| v.parse().ok())
            .unwrap_or(31.2357);

        Ok(UserLocation {
            city_name: city,
            latitude: lat,
            longitude: lon,
        })
    }

    pub fn set_location(
        &self,
        city_name: &str,
        latitude: f64,
        longitude: f64,
    ) -> Result<(), AppError> {
        let conn = self
            .conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))?;
        conn.execute(
            "INSERT INTO settings (key, value) VALUES ('city_name', ?1) ON CONFLICT(key) DO UPDATE SET value = excluded.value",
            params![city_name],
        )?;
        conn.execute(
            "INSERT INTO settings (key, value) VALUES ('latitude', ?1) ON CONFLICT(key) DO UPDATE SET value = excluded.value",
            params![latitude.to_string()],
        )?;
        conn.execute(
            "INSERT INTO settings (key, value) VALUES ('longitude', ?1) ON CONFLICT(key) DO UPDATE SET value = excluded.value",
            params![longitude.to_string()],
        )?;
        Ok(())
    }
}
