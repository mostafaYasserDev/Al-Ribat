# Al-Ribat: AI Agent Guidelines & Architecture Rules (دستور الذكاء الاصطناعي)

This document is the single source of truth for AI agents (and human developers) modifying this repository.
Follow these rules strictly to prevent context drift, hallucinations, and code degradation.

---

## 1. Core Principles

1. **Context Isolation (العزل السياقي)**:
   - Work strictly within the target feature's boundary. Do NOT read or touch unrelated features unless a shared contract in `core/` or `domain/` explicitly requires it.
   - Keep interactions localized to minimize token consumption and avoid hallucinated dependencies.

2. **High Cohesion over Line-Count Limits (التماسك الحقيقي)**:
   - **Never** split a single class into artificial `part` / `part of` mixin files simply to hit an arbitrary line limit (e.g., <= 100 lines).
   - An entity or notifier should be self-contained in its own file with explicit imports, clear encapsulation, and full visibility.

3. **Pure Modern Dart 3 (No Code-Gen Trap)**:
   - Do **NOT** introduce `freezed`, `json_serializable`, or `riverpod_generator` without explicit user instruction.
   - Rely on Dart 3 modern language features: `sealed` classes for states, `records` for lightweight tuples, and pattern matching / switch expressions.

4. **Layer Flow & Dependency Rule**:
   - `presentation -> application -> domain <- data`
   - The `domain` layer has ZERO dependencies on Flutter, Hive, or Firebase.
   - `services` are standalone utilities coordinated at the `application` level.

---

## 2. Directory Structure (Feature-First Evolution)

The project is transitioning to a **Feature-First** structure:
```
lib/
├── app/                  # Application bootstrap, routing, app-level theme
├── core/                 # Shared utilities, failures, constants, security
└── features/             # Vertical feature slices (or domain/data/app slices during transition)
    ├── prayer/           # Adhan calculation, prayer schedules, location
    ├── activities/       # Daily tasks, habits, measurable goals
    ├── projects/         # Project workspaces & task groups
    ├── focus/            # Focus timer, foreground service, pomodoro
    ├── reflections/      # Daily journaling & reflection entries
    └── settings/         # Backups, cloud sync, PIN security, preferences
```

---

## 3. State Management (Riverpod)

- Use explicit Riverpod 2.x `AsyncNotifier` or `Notifier` classes.
- Handle all 3 states in UI using `.when()` or `pattern matching`: data, error, loading.
- Never write raw exception messages to the user; map them to `AppFailure`.

---

## 4. Verification Gate (MUST RUN AFTER ANY CHANGE)

After creating or modifying code, verify with:
```bash
python3 tool/l10n_audit.py --strict
dart format lib test
flutter analyze --no-pub
flutter test --no-pub
```
Zero analyzer errors or warnings allowed. All tests must pass before completing any task.

### Localization Workflow (Single Source of Truth = `app_ar.arb`)
- Never hardcode user-facing Arabic strings in `lib/`.
- When adding or changing UI copy, add/edit the key in `lib/l10n/app_ar.arb` first, then run `python3 tool/l10n_sync.py --export-missing /tmp/missing.json` (catches both **missing** and **stale** keys whose Arabic text changed via `lib/l10n/.l10n_hashes.json`), translate naturally across all 5 target locales (`en`, `id`, `tr`, `fr`, `ur`) respecting Islamic terminology (never literal machine translation), and import via `python3 tool/l10n_sync.py --import-json /tmp/translated.json` (which updates hashes and runs `flutter gen-l10n`).
- When deleting keys from `app_ar.arb`, run `python3 tool/l10n_sync.py --prune` to remove orphaned keys from the other 5 locales.
- Local git pre-commit hook: `cp tool/git_hooks/pre-commit .git/hooks/pre-commit && chmod +x .git/hooks/pre-commit`.
- For code without `BuildContext` (services, notifications, `AppFailure`), use `ActiveL10n.current`.
- Verify `python3 tool/l10n_audit.py` reports `ARB parity: OK (6 locales synchronized)` before committing.

---

## 5. UI/UX Design Language (Telegram + Apple iOS)

Follow this visual and interaction standard for all UI additions and edits (mobile-first, RTL Arabic).
**Always read [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) and reuse `lib/core/ui/design_system.dart` + `lib/core/theme/app_design_tokens.dart` before creating new UI.**

1. **Use This Instead of Raw Material (Mandatory Mapping)**:
   - Use `InsetGroupedCard` instead of flat Material `Card` / raw `ListTile` lists.
   - Use `SquircleIconBadge` instead of bare icons or solid circles.
   - Use `SelectablePill` instead of `ChoiceChip` / `FilterChip`.
   - Use `SoftActionButton` instead of harsh solid-color buttons (`ElevatedButton`).
   - Use `CircularCheckToggle` instead of square `Checkbox` / `CheckboxListTile`.
   - Use `EdgeFadeHorizontalList` for horizontal scrolling pill rows so edges fade smoothly.
   - Use `AppSheetHeader` for all modal bottom sheets (`radiusSheet = 26`).
   - Use `appSnack(...)` (with `actionLabel: 'تراجع'` for deletes!) instead of raw `ScaffoldMessenger.showSnackBar`.
   - Use `showAnchoredSettingsMenu` instead of abrupt generic Material `AlertDialog`s for contextual choices/confirmations.

2. **Motion & Tactile Feedback**:
   - Wrap interactive cards/buttons in `PressableScale` or `AnimatedScale` with subtle `HapticFeedback.selectionClick()` / `lightImpact()`.
   - Use `StaggeredEntrance` for newly appearing grids/card lists and `AnimatedSize` / `AnimatedSwitcher` for expandable sections.
   - Use `AppDesignTokens` curves (`easeOut`, `springOut`) and durations (`fast`, `normal`, `entrance`).
   - Soft destructive styling: muted red text/icon with a light tinted background (`alpha: 0.10–0.14`), never heavy solid red blocks.

3. **Sliders & Expensive Updates**:
   - Commit slider values on `onChangeEnd` (using local draft state during `onChanged`) to keep UI dragging 60fps without redundant disk writes or provider rebuilds.

4. **Golden Reference Screens** (match this polish level on every new feature):
   - `lib/features/projects/presentation/widgets/bulk_assign_tasks_sheet.dart`
   - `lib/features/projects/presentation/widgets/project_templates_sheet.dart`
   - `lib/features/projects/presentation/widgets/projects_grid_view.dart`

### Store Assets & Localized Screenshots (6 Locales)
- See [docs/STORE_ASSETS_PIPELINE.md](docs/STORE_ASSETS_PIPELINE.md). Run `bash tool/generate_store_assets.sh` to regenerate all 36 localized Google Play screenshots, 6 feature graphics, and 36 website phone screenshots automatically.

---

## 6. Post-Task Delivery

After passing the Verification Gate on any code-modification task:
1. **Push to GitHub**: Stage, commit with a clear message, and push to `origin main`.
2. **Launch / Restart Linux App**: Restart `flutter run -d linux --no-pub` (killing any previous `al_ribat` process cleanly with `pkill -x al_ribat || true`) so the user can preview changes immediately.

---

## 7. Critical Engineering & Domain Rules (دروس هندسية ملزمة)

1. **Preserve Activity History on Any Edit**:
   - Whenever reconstructing an `ActivityItem` in sheets or dialogs (e.g., `AddActivitySheet`, `ProjectTaskActions`), ALWAYS preserve `history`, `historyDates`, `skippedDates`, and `orderIndex`. Never silently drop completion/skip records.

2. **Nullable Fields in `copyWith`**:
   - Never rely on `field ?? this.field` when a caller needs to clear a nullable field to `null`. Always provide explicit `bool clear<Field> = false` flags (e.g., `clearProjectName`, `clearGroupName`, `clearLocalModel`, `clearPinnedQuote`).

3. **Android / Google Play Store Compliance**:
   - Never include `com.google.firebase:firebase-analytics` or any dependency that injects `com.google.android.gms.permission.AD_ID` (keep `tools:node="remove"` for `AD_ID` in `AndroidManifest.xml`).
   - Keep `FlutterForegroundTask` declared as `foregroundServiceType="specialUse"` with `FOREGROUND_SERVICE_SPECIAL_USE` (never `dataSync`) for the focus countdown timer.
   - Never call `.request()` on `scheduleExactAlarm` inside automatic notification-scheduling loops; only check `.status` during background/automatic scheduling.

4. **Time, Dates, & Prayer Calculation**:
   - Use wall-clock timestamps (`DateTime.now()`) for timer elapsed/remaining calculations—never increment/decrement counters per `Timer.periodic` tick.
   - Use calendar date arithmetic `DateTime(d.year, d.month, d.day ± 1)` instead of `Duration(days: 1)` to stay DST-safe.
   - Always infer regional prayer calculation method and Asr madhab via `LocationPrayerDefaults.infer(...)` on both automatic GPS locks and manual city selection.
