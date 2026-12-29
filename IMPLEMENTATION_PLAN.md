# CarCareDIY Implementation Plan

## Goal

Build an offline-first Flutter mobile application (`CarCareDIY`) that helps car owners track vehicle maintenance, log DIY services and costs, monitor upcoming service intervals by mileage or date, and follow step-by-step DIY car care guides.

When opened, the app presents a Material 3 dashboard with active vehicle status, upcoming/overdue maintenance alerts, recent service logs, bottom navigation, and light/dark theme support.

## Screens

- **Dashboard (Home)**: Active vehicle summary, upcoming/overdue maintenance alerts, quick-log action, and recent service summary.
- **Service Log (History)**: Add, view, filter, and delete DIY maintenance records with mileage, cost, category, and notes.
- **DIY Guides**: Step-by-step car care guides (oil change, tire rotation, brake inspection, air filter, battery check) with tools list and safety tips.
- **Garage (Vehicles)**: Add, edit, and switch between vehicles and update current odometer readings.
- **Settings**: Light/dark theme mode, distance unit preference (`km` / `mi`), data reset, and app information.

## Bottom Navigation

- Home (Dashboard)
- Log (Service History)
- Guides (DIY Guides)
- Garage (Vehicles)

## Data Model and Offline Persistence

- `Vehicle`: `id`, `name`, `make`, `model`, `year`, `odometer`, `createdAt`.
- `MaintenanceRecord`: `id`, `vehicleId`, `title`, `category`, `date`, `odometer`, `cost`, `notes`, `nextDueOdometer`, `nextDueDate`.
- `DiyGuide`: `id`, `title`, `category`, `difficulty`, `estimatedMinutes`, `tools`, `steps`, `safetyTip`.
- `AppPreferences`: `themeMode` (`system`, `light`, `dark`), `distanceUnit` (`km`, `mi`), `selectedVehicleId`.
- Persist vehicles, maintenance records, and preferences locally in `SharedPreferences` using JSON encoding; no login or network dependency required.

## Theme and Folder Structure

- Material 3 with light and dark themes, consistent color scheme, cards, and accessible contrast.
- `lib/main.dart`: App entry point and state initialization.
- `lib/app.dart`: Root `MaterialApp` and bottom-navigation shell.
- `lib/models/`: `vehicle.dart`, `maintenance_record.dart`, `diy_guide.dart`, `app_preferences.dart`.
- `lib/data/`: `default_guides.dart` (built-in offline DIY guides).
- `lib/services/`: `local_storage_service.dart` (`SharedPreferences` JSON persistence).
- `lib/providers/`: `car_care_provider.dart` (`ChangeNotifier` state management).
- `lib/screens/`: `dashboard_screen.dart`, `service_log_screen.dart`, `guides_screen.dart`, `garage_screen.dart`, `settings_screen.dart`.
- `lib/widgets/`: Reusable cards, add/edit dialogs, and alert badges.
- `lib/theme/`: `app_theme.dart` (light/dark `ThemeData`).
- `lib/utils/`: `formatters.dart` (distance, currency, and date formatting).

## Milestones

| Milestone | Deliverable |
|---|---|
| M1 | Flutter project scaffold, `CarCareDIY` theme (light/dark), models, and bottom navigation shell. |
| M2 | Offline `SharedPreferences` storage and `CarCareProvider` state management with seed/sample data support. |
| M3 | Garage screen (add/edit/switch vehicles, update odometer) and Dashboard summary + alerts. |
| M4 | Service Log screen (add/filter/delete maintenance records, next-due calculation). |
| M5 | DIY Guides screen with searchable categories, tools, step-by-step instructions, and safety notes. |
| M6 | Settings screen (theme, units, reset data), unit & widget tests, `flutter analyze`, and `flutter test`. |

## Verification

- Run `flutter analyze` (0 errors/warnings) and `flutter test` after implementation.
- Include unit tests for models, maintenance due-status calculations, formatters, and `SharedPreferences` persistence, plus widget tests for navigation and core flows.
