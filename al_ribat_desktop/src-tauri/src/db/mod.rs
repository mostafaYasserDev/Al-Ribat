use std::path::Path;
use std::sync::Mutex;

use chrono::Utc;
use rusqlite::{params, Connection};
use serde::{Deserialize, Serialize};
use uuid::Uuid;

use crate::error::AppError;
use crate::prayer::{infer_prayer_defaults, CalculationMethodId, MadhabId};

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ActivityItem {
    pub id: String,
    pub title: String,
    pub description: Option<String>,
    pub activity_type: String,
    pub linked_prayer: Option<String>,
    pub repetition: String,
    pub repeat_days: Vec<i32>,
    pub target_date: Option<String>,
    pub is_measurable: bool,
    pub target_goal: Option<f64>,
    pub goal_unit: Option<String>,
    pub progress: f64,
    pub is_done: bool,
    pub project_id: Option<String>,
    pub group_name: Option<String>,
    pub updated_at_ms: i64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct CreateActivityInput {
    pub title: String,
    pub description: Option<String>,
    pub activity_type: String,
    pub linked_prayer: Option<String>,
    pub repetition: String,
    pub repeat_days: Vec<i32>,
    pub target_date: Option<String>,
    pub is_measurable: bool,
    pub target_goal: Option<f64>,
    pub goal_unit: Option<String>,
    pub project_id: Option<String>,
    pub group_name: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ProjectGroupInfo {
    pub name: String,
    pub description: Option<String>,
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
    pub groups: Vec<ProjectGroupInfo>,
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
    pub calculation_method: String,
    pub madhab: String,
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
                phase TEXT NOT NULL DEFAULT 'dhuhr',
                kind TEXT NOT NULL DEFAULT 'task',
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

        Self::migrate_columns(&conn)?;

        let state = Self {
            conn: Mutex::new(conn),
        };
        state.seed_if_empty()?;
        Ok(state)
    }

    fn migrate_columns(conn: &Connection) -> Result<(), AppError> {
        let migrations = [
            "ALTER TABLE activities ADD COLUMN description TEXT",
            "ALTER TABLE activities ADD COLUMN activity_type TEXT NOT NULL DEFAULT 'afterPrayer'",
            "ALTER TABLE activities ADD COLUMN linked_prayer TEXT",
            "ALTER TABLE activities ADD COLUMN repetition TEXT NOT NULL DEFAULT 'daily'",
            "ALTER TABLE activities ADD COLUMN repeat_days_json TEXT NOT NULL DEFAULT '[]'",
            "ALTER TABLE activities ADD COLUMN target_date TEXT",
            "ALTER TABLE activities ADD COLUMN is_measurable INTEGER NOT NULL DEFAULT 0",
            "ALTER TABLE activities ADD COLUMN target_goal REAL",
            "ALTER TABLE activities ADD COLUMN goal_unit TEXT",
            "ALTER TABLE activities ADD COLUMN progress REAL NOT NULL DEFAULT 0",
            "ALTER TABLE activities ADD COLUMN group_name TEXT",
            "ALTER TABLE projects ADD COLUMN groups_json TEXT NOT NULL DEFAULT '[]'",
        ];
        for sql in migrations {
            let _ = conn.execute(sql, []);
        }
        // Backfill linked_prayer from legacy phase column when null
        let _ = conn.execute(
            "UPDATE activities SET linked_prayer = phase WHERE linked_prayer IS NULL AND activity_type != 'independent'",
            [],
        );
        Ok(())
    }

    fn lock_conn(&self) -> Result<std::sync::MutexGuard<'_, Connection>, AppError> {
        self.conn
            .lock()
            .map_err(|_| AppError::Prayer("فشل قفل قاعدة البيانات".to_string()))
    }

    fn seed_if_empty(&self) -> Result<(), AppError> {
        let conn = self.lock_conn()?;
        let count: i64 = conn.query_row("SELECT COUNT(*) FROM activities", [], |r| r.get(0))?;
        if count > 0 {
            return Ok(());
        }

        let now = Utc::now().timestamp_millis();
        let team_proj_id = Uuid::new_v4().to_string();
        let personal_proj_id = Uuid::new_v4().to_string();

        let default_groups = serde_json::to_string(&vec![
            ProjectGroupInfo {
                name: "التأسيس".to_string(),
                description: Some("المهام الأساسية لإطلاق المشروع".to_string()),
            },
            ProjectGroupInfo {
                name: "التطوير".to_string(),
                description: None,
            },
        ])?;

        conn.execute(
            "INSERT INTO projects (id, name, description, color_hex, is_team, workspace_path, groups_json, updated_at_ms)
             VALUES (?1, ?2, ?3, ?4, 1, NULL, ?5, ?6)",
            params![
                team_proj_id,
                "منظومة الرباط — الفريق",
                "مساحة عمل مشتركة لتطوير المنظومة وتنسيق المهام حول أوقات الصلاة",
                "#76C893",
                default_groups,
                now
            ],
        )?;

        conn.execute(
            "INSERT INTO projects (id, name, description, color_hex, is_team, workspace_path, groups_json, updated_at_ms)
             VALUES (?1, ?2, ?3, ?4, 0, NULL, ?5, ?6)",
            params![
                personal_proj_id,
                "بناء العادات والورد اليومي",
                "مجموعة أوراد ومهام التطوير الشخصي المرتبطة بالصلوات",
                "#D8B26E",
                serde_json::to_string(&vec![ProjectGroupInfo {
                    name: "الأوراد".to_string(),
                    description: None,
                }])?,
                now
            ],
        )?;

        let seeds = [
            (
                "أذكار الصباح",
                "afterPrayer",
                Some("fajr"),
                "daily",
                false,
                None,
                None,
                0.0,
                true,
                Some(personal_proj_id.as_str()),
                Some("الأوراد"),
            ),
            (
                "مراجعة ورد القرآن",
                "beforePrayer",
                Some("dhuhr"),
                "daily",
                true,
                Some(20.0),
                Some("صفحة"),
                8.0,
                false,
                Some(personal_proj_id.as_str()),
                Some("الأوراد"),
            ),
            (
                "جلسة عمل عميق على المشروع",
                "afterPrayer",
                Some("dhuhr"),
                "daily",
                false,
                None,
                None,
                0.0,
                false,
                Some(team_proj_id.as_str()),
                Some("التطوير"),
            ),
            (
                "أذكار المساء",
                "afterPrayer",
                Some("asr"),
                "daily",
                false,
                None,
                None,
                0.0,
                false,
                Some(personal_proj_id.as_str()),
                Some("الأوراد"),
            ),
            (
                "مشي أو رياضة خفيفة",
                "independent",
                None,
                "daily",
                true,
                Some(30.0),
                Some("دقيقة"),
                10.0,
                false,
                None,
                None,
            ),
        ];

        for (title, atype, prayer, rep, meas, goal, unit, prog, done, pid, gname) in seeds {
            conn.execute(
                "INSERT INTO activities (
                    id, title, phase, kind, is_done, project_id, updated_at_ms,
                    activity_type, linked_prayer, repetition, repeat_days_json,
                    is_measurable, target_goal, goal_unit, progress, group_name
                ) VALUES (?1, ?2, ?3, 'task', ?4, ?5, ?6, ?7, ?8, ?9, '[]', ?10, ?11, ?12, ?13, ?14)",
                params![
                    Uuid::new_v4().to_string(),
                    title,
                    prayer.unwrap_or("dhuhr"),
                    if done { 1 } else { 0 },
                    pid,
                    now,
                    atype,
                    prayer,
                    rep,
                    if meas { 1 } else { 0 },
                    goal,
                    unit,
                    prog,
                    gname
                ],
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
                    team_proj_id,
                    title,
                    assignee,
                    status,
                    phase,
                    now
                ],
            )?;
        }

        conn.execute(
            "INSERT OR IGNORE INTO settings (key, value) VALUES
             ('city_name', 'القاهرة'),
             ('latitude', '30.0444'),
             ('longitude', '31.2357'),
             ('calculation_method', 'egyptian'),
             ('madhab', 'shafi')",
            [],
        )?;

        Ok(())
    }

    pub fn list_activities(&self) -> Result<Vec<ActivityItem>, AppError> {
        let conn = self.lock_conn()?;
        let mut stmt = conn.prepare(
            "SELECT id, title, description, activity_type, linked_prayer, repetition,
                    repeat_days_json, target_date, is_measurable, target_goal, goal_unit,
                    progress, is_done, project_id, group_name, updated_at_ms
             FROM activities ORDER BY is_done ASC, updated_at_ms DESC",
        )?;
        let rows = stmt.query_map([], |row| {
            let days_raw: String = row.get(6)?;
            let repeat_days: Vec<i32> = serde_json::from_str(&days_raw).unwrap_or_default();
            Ok(ActivityItem {
                id: row.get(0)?,
                title: row.get(1)?,
                description: row.get(2)?,
                activity_type: row.get(3)?,
                linked_prayer: row.get(4)?,
                repetition: row.get(5)?,
                repeat_days,
                target_date: row.get(7)?,
                is_measurable: row.get::<_, i64>(8)? != 0,
                target_goal: row.get(9)?,
                goal_unit: row.get(10)?,
                progress: row.get(11)?,
                is_done: row.get::<_, i64>(12)? != 0,
                project_id: row.get(13)?,
                group_name: row.get(14)?,
                updated_at_ms: row.get(15)?,
            })
        })?;
        rows.collect::<Result<Vec<_>, _>>().map_err(Into::into)
    }

    pub fn add_activity_full(&self, input: CreateActivityInput) -> Result<ActivityItem, AppError> {
        let id = Uuid::new_v4().to_string();
        let now = Utc::now().timestamp_millis();
        let days_json = serde_json::to_string(&input.repeat_days)?;
        let linked = if input.activity_type == "independent" {
            None
        } else {
            input.linked_prayer.clone().or(Some("dhuhr".to_string()))
        };

        let item = ActivityItem {
            id: id.clone(),
            title: input.title.trim().to_string(),
            description: input.description,
            activity_type: input.activity_type.clone(),
            linked_prayer: linked.clone(),
            repetition: input.repetition.clone(),
            repeat_days: input.repeat_days,
            target_date: input.target_date,
            is_measurable: input.is_measurable,
            target_goal: input.target_goal,
            goal_unit: input.goal_unit,
            progress: 0.0,
            is_done: false,
            project_id: input.project_id,
            group_name: input.group_name,
            updated_at_ms: now,
        };

        let conn = self.lock_conn()?;
        conn.execute(
            "INSERT INTO activities (
                id, title, description, phase, kind, is_done, project_id, updated_at_ms,
                activity_type, linked_prayer, repetition, repeat_days_json, target_date,
                is_measurable, target_goal, goal_unit, progress, group_name
             ) VALUES (?1, ?2, ?3, ?4, 'task', 0, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12, ?13, ?14, 0.0, ?15)",
            params![
                item.id,
                item.title,
                item.description,
                linked.as_deref().unwrap_or("dhuhr"),
                item.project_id,
                item.updated_at_ms,
                item.activity_type,
                item.linked_prayer,
                item.repetition,
                days_json,
                item.target_date,
                if item.is_measurable { 1 } else { 0 },
                item.target_goal,
                item.goal_unit,
                item.group_name,
            ],
        )?;
        Ok(item)
    }

    pub fn toggle_activity(&self, id: &str) -> Result<(), AppError> {
        let now = Utc::now().timestamp_millis();
        let conn = self.lock_conn()?;
        conn.execute(
            "UPDATE activities SET is_done = CASE WHEN is_done = 0 THEN 1 ELSE 0 END, updated_at_ms = ?2 WHERE id = ?1",
            params![id, now],
        )?;
        Ok(())
    }

    pub fn update_activity_progress(&self, id: &str, delta: f64) -> Result<ActivityItem, AppError> {
        let now = Utc::now().timestamp_millis();
        {
            let conn = self.lock_conn()?;
            let (curr, goal): (f64, Option<f64>) = conn.query_row(
                "SELECT progress, target_goal FROM activities WHERE id = ?1",
                params![id],
                |r| Ok((r.get(0)?, r.get(1)?)),
            )?;
            let next = (curr + delta).max(0.0);
            let done = goal.map(|g| next >= g).unwrap_or(false);
            conn.execute(
                "UPDATE activities SET progress = ?2, is_done = ?3, updated_at_ms = ?4 WHERE id = ?1",
                params![id, next, if done { 1 } else { 0 }, now],
            )?;
        }
        let all = self.list_activities()?;
        all.into_iter()
            .find(|a| a.id == id)
            .ok_or_else(|| AppError::Prayer("لم يتم العثور على النشاط".to_string()))
    }

    pub fn delete_activity(&self, id: &str) -> Result<(), AppError> {
        let conn = self.lock_conn()?;
        conn.execute("DELETE FROM activities WHERE id = ?1", params![id])?;
        Ok(())
    }

    pub fn list_projects(&self) -> Result<Vec<ProjectItem>, AppError> {
        let conn = self.lock_conn()?;
        let mut stmt = conn.prepare(
            "SELECT id, name, description, color_hex, is_team, workspace_path, groups_json, updated_at_ms
             FROM projects ORDER BY updated_at_ms DESC",
        )?;
        let rows = stmt.query_map([], |row| {
            let raw: String = row.get(6)?;
            let groups: Vec<ProjectGroupInfo> = serde_json::from_str(&raw).unwrap_or_default();
            Ok(ProjectItem {
                id: row.get(0)?,
                name: row.get(1)?,
                description: row.get(2)?,
                color_hex: row.get(3)?,
                is_team: row.get::<_, i64>(4)? != 0,
                workspace_path: row.get(5)?,
                groups,
                updated_at_ms: row.get(7)?,
            })
        })?;
        rows.collect::<Result<Vec<_>, _>>().map_err(Into::into)
    }

    pub fn create_project(
        &self,
        name: &str,
        description: &str,
        color_hex: &str,
        is_team: bool,
        group_names: Vec<String>,
    ) -> Result<ProjectItem, AppError> {
        let now = Utc::now().timestamp_millis();
        let groups: Vec<ProjectGroupInfo> = group_names
            .into_iter()
            .map(|g| g.trim().to_string())
            .filter(|g| !g.is_empty())
            .map(|name| ProjectGroupInfo {
                name,
                description: None,
            })
            .collect();
        let groups_json = serde_json::to_string(&groups)?;
        let item = ProjectItem {
            id: Uuid::new_v4().to_string(),
            name: name.trim().to_string(),
            description: description.trim().to_string(),
            color_hex: color_hex.to_string(),
            is_team,
            workspace_path: None,
            groups,
            updated_at_ms: now,
        };
        let conn = self.lock_conn()?;
        conn.execute(
            "INSERT INTO projects (id, name, description, color_hex, is_team, workspace_path, groups_json, updated_at_ms)
             VALUES (?1, ?2, ?3, ?4, ?5, NULL, ?6, ?7)",
            params![
                item.id,
                item.name,
                item.description,
                item.color_hex,
                if item.is_team { 1 } else { 0 },
                groups_json,
                item.updated_at_ms
            ],
        )?;
        Ok(item)
    }

    pub fn list_team_tasks(&self) -> Result<Vec<TeamTaskItem>, AppError> {
        let conn = self.lock_conn()?;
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
        let conn = self.lock_conn()?;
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
        let conn = self.lock_conn()?;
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
        let conn = self.lock_conn()?;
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
        let conn = self.lock_conn()?;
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
        let conn = self.lock_conn()?;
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
        let method: String = conn
            .query_row(
                "SELECT value FROM settings WHERE key = 'calculation_method'",
                [],
                |r| r.get(0),
            )
            .unwrap_or_else(|_| {
                infer_prayer_defaults(Some(&city), lat, lon)
                    .0
                    .as_str()
                    .to_string()
            });
        let madhab: String = conn
            .query_row("SELECT value FROM settings WHERE key = 'madhab'", [], |r| {
                r.get(0)
            })
            .unwrap_or_else(|_| {
                infer_prayer_defaults(Some(&city), lat, lon)
                    .1
                    .as_str()
                    .to_string()
            });

        Ok(UserLocation {
            city_name: city,
            latitude: lat,
            longitude: lon,
            calculation_method: method,
            madhab,
        })
    }

    pub fn set_location(
        &self,
        city_name: &str,
        latitude: f64,
        longitude: f64,
        auto_infer_method: bool,
    ) -> Result<UserLocation, AppError> {
        {
            let conn = self.lock_conn()?;
            let upsert = "INSERT INTO settings (key, value) VALUES (?1, ?2) ON CONFLICT(key) DO UPDATE SET value = excluded.value";
            conn.execute(upsert, params!["city_name", city_name])?;
            conn.execute(upsert, params!["latitude", latitude.to_string()])?;
            conn.execute(upsert, params!["longitude", longitude.to_string()])?;

            if auto_infer_method {
                let (method, madhab) = infer_prayer_defaults(Some(city_name), latitude, longitude);
                conn.execute(upsert, params!["calculation_method", method.as_str()])?;
                conn.execute(upsert, params!["madhab", madhab.as_str()])?;
            }
        }
        self.get_location()
    }

    pub fn set_prayer_config(
        &self,
        calculation_method: &str,
        madhab: &str,
    ) -> Result<UserLocation, AppError> {
        let valid_method = CalculationMethodId::from_str_id(calculation_method);
        let valid_madhab = MadhabId::from_str_id(madhab);
        {
            let conn = self.lock_conn()?;
            let upsert = "INSERT INTO settings (key, value) VALUES (?1, ?2) ON CONFLICT(key) DO UPDATE SET value = excluded.value";
            conn.execute(upsert, params!["calculation_method", valid_method.as_str()])?;
            conn.execute(upsert, params!["madhab", valid_madhab.as_str()])?;
        }
        self.get_location()
    }
}
