# CureLink

CureLink is a bilingual (English / Arabic) Flutter app that helps patients manage their medication routine and lets caregivers stay informed about adherence. It combines medication scheduling, reminders, dose tracking, patient–caregiver connections, emergency SOS alerts, and an in-app AI assistant.


## Table of contents

1. [Features](#features)
2. [User roles](#user-roles)
3. [Tech stack](#tech-stack)
4. [Architecture](#architecture)
5. [Project structure](#project-structure)
6. [Getting started](#getting-started)
7. [Testing](#testing)
8. [Backend: Cloudflare Worker](#backend-cloudflare-worker)
9. [Data model (Firestore)](#data-model-firestore)
10. [AI assistant](#ai-assistant)
11. [Known limitations](#known-limitations)
12. [Roadmap](#roadmap)
13. [Further documentation](#further-documentation)

---

## Features

### Accounts and onboarding
- Three-page onboarding (reminders, tracking, caregiver connections), with skip.
- Email/password sign-up with validation (name, phone, email, password strength, confirmation), login, password reset by email, and sign-out with confirmation.
- Profile completion: name, role, age group, emergency contact (name and phone), optional profile photo.
- Every member gets a unique **CureLink ID**, shown and copyable in the Profile screen, used to connect patients and caregivers.

### Medications
- Add, view, edit, and delete medications (deletion asks for confirmation).
- Form fields: name, dose and quantity, time, relation to food, frequency, treatment duration, weekdays, description, notes, optional image.
- Frequency: every day, every other day, specific weekdays, or as needed.
- Duration: 7, 14, or 30 days, or ongoing. The start date is the day the medication is created.
- Name suggestions from a local medication catalog (English and Arabic names).

### Schedule, calendar, and reminders
- **Schedule:** chronological doses with filters (Yesterday / Today / All) and statuses: Upcoming, Due Now, Taken, Snoozed, Missed.
- **Calendar:** monthly view with markers on days that have doses and a per-day dose list.
- **Reminders:** local notifications at the scheduled time, plus another at the ten-minute boundary if the dose is unconfirmed. The reminder screen offers **Mark as Taken**, **Snooze 10 min**, and **Snooze 30 min**, and supports a full-screen experience.
- Background schedule refresh through Workmanager; an Android-only alarm bridge (`packages/curelink_alarm_bridge`) for exact alarms.
- An Alarm Permissions page in Settings for notification and exact-alarm permissions.

### Caregivers and connections
- A caregiver sends a connection request using the patient's CureLink ID; the patient accepts or rejects it.
- Accepted caregivers can view the patient's schedule, and add or edit their medications. Pending requests grant no access. Access is enforced by Firestore Security Rules.
- Validation covers invalid IDs, self-connection, duplicate pending requests, and existing connections. Rejected requests can be sent again.
- **Caregiver dashboard:** connected patient cards, taken / missed / pending counts, and recent missed-dose alerts.
- **Missed-dose alerts:** a Cloudflare Worker notifies accepted caregivers and writes entries into their notification feed.

### Emergency SOS
- The Emergency screen is reached from the patient home. The SOS button must be **pressed and held for 3 seconds** to avoid accidental activation.
- The app creates an SOS request; a Cloudflare Worker finds the patient's accepted caregivers and sends push notifications through Firebase Cloud Messaging.
- Request states: Pending, Sent, Partially sent, Failed, Verification failed. A failed request can be retried.
- The emergency contact from the profile is displayed on the Emergency screen but is **not** currently an SOS recipient.

### Notifications
- A notification feed that combines feed entries with dose records (medication, dosage, schedule, status) for a time range, with an empty state.

### Settings
- Language (English / Arabic), theme (Light / Dark / System), alarm permissions, sign-out. Preferences persist locally with `shared_preferences`.

### AI assistant
- A floating robot button (patient and caregiver modes) opens the **Cura AI Assistant**, a Gemini-powered chatbot that explains how to use the app and gives general health information. See [AI assistant](#ai-assistant).

---

## User roles

| Role | What it does |
|---|---|
| **Patient** | Manages personal medications, schedule, and reminders; accepts caregiver requests; can trigger SOS |
| **Caregiver** | Monitors connected patients and manages their medications |
| **Both** | Has both experiences and can switch between **Patient mode** and **Caregiver mode** (starts in Patient mode) |

Age group is chosen during setup: **Child**, **Teen / Adult**, or **Older Adult**.
Child and Older Adult accounts are restricted to the Patient role. Teen / Adult accounts can pick any of the three roles.

---

## Tech stack

| Area | Technology |
|---|---|
| Framework | Flutter, Dart SDK `^3.9.0` |
| State management | `flutter_bloc` (Cubits) |
| Auth and data | Firebase Auth, Cloud Firestore, Firebase Messaging (FCM) |
| Backend processing | Cloudflare Worker (SOS and missed-dose alerts) |
| Notifications and scheduling | `flutter_local_notifications`, `timezone`, `flutter_timezone`, `workmanager`, local package `curelink_alarm_bridge` |
| AI | Google Gemini API (plain HTTPS via `http`, no AI SDK) |
| Image upload | Cloudinary (HTTP), `image_picker` |
| Localization | `flutter_localizations`, `intl`, ARB files (English, Arabic) |
| Other | `shared_preferences`, `table_calendar`, `flutter_svg`, `font_awesome_flutter`, `flutter_dotenv`, `emails_validator` |
| Testing | `flutter_test`, `fake_cloud_firestore`, `firebase_auth_mocks` |

> `firebase_storage` and `cloud_functions` are listed in `pubspec.yaml`, but the application code does not appear to use them. The old Firebase Functions are retired (see `functions/README.md`); the Cloudflare Worker is the active backend.

---

## Architecture

The project is **feature-first**, with data, state, and presentation separated inside most features:

- **Presentation:** pages and widgets.
- **State:** Cubits for login, sign-up, forgot password, profile, schedule, calendar, home, medication, caregiver home, SOS, settings, and chat.
- **Data:** repositories, services, and models.

Several repositories and services accept injected Firebase or HTTP dependencies, which makes them testable. There is no central dependency-injection container; some screens still call Firebase directly.

```mermaid
flowchart LR
    UI[Pages and widgets] --> C[Cubits]
    C --> R[Repositories / Services]
    R --> FA[Firebase Auth]
    R --> FS[(Cloud Firestore)]
    R --> FCM[Firebase Messaging]
    R --> GEM[Gemini API]
    R --> CLD[Cloudinary]
    SOS[Cloudflare Worker] --> FS
    SOS --> FCM
```

### Startup (`lib/main.dart`)
1. Loads `.env` (optional) and initializes Firebase with `DefaultFirebaseOptions.currentPlatform`.
2. Initializes Workmanager and registers a periodic dose-schedule refresh.
3. Initializes FCM and local dose notifications.
4. Listens to Firebase Auth changes to clear chat state, register or unregister push tokens, and sync dose schedules.
5. Loads date formatting for Arabic and English, then provides `SettingsCubit` and `ChatCubit` to the app.

### Session and routing
The splash screen and `SessionGate` read the Firestore profile. `SessionDestinationResolver` decides where to go:

```mermaid
flowchart TD
    A[App start] --> B{Signed in?}
    B -- No --> L[Login / Onboarding]
    B -- Yes --> P{Profile complete?}
    P -- No --> CP[Complete profile]
    P -- Yes --> R{Role}
    R -- Patient --> PH[Patient home]
    R -- Both --> PH
    R -- Caregiver --> CH[Caregiver home]
    PH -. switch mode .-> CH
```

`MainShell` hosts the bottom navigation (Home, Schedule, Calendar, Notifications, Profile). Age group affects which roles are allowed, but it does **not** select a different home screen.

---

## Project structure

```text
lib/
├── core/            auth/session, router, services (notifications, FCM, upload),
│                    settings, theme, utils, shared widgets
├── features/
│   ├── add_medication/   calendar/   caregiver/   chat/   connections/
│   ├── emergency/        medicine_details/   notifications/   onboarding/
│   ├── patient/          profile/   role_selction/   schedule/   shell/
│   └── auth/             sign-up, login, password reset, validators
├── l10n/            app_en.arb, app_ar.arb and generated localization
└── main.dart
packages/curelink_alarm_bridge/   Android alarm bridge (local package)
cloudflare-worker/                SOS and missed-dose backend
docs/                             Extra documentation
test/                             Unit and widget tests
firestore.rules, firestore.indexes.json, firebase.json
```

(`role_selction` is spelled that way in the repository.)

---

## Getting started

### Prerequisites
- A Flutter SDK compatible with Dart `^3.9.0`, plus the toolchain for your target (Android Studio / Android SDK, Xcode for iOS, or a desktop toolchain).
- A Firebase project with **Authentication** (email/password), **Cloud Firestore**, and **Cloud Messaging** enabled.
- *(Optional)* a Gemini API key from [Google AI Studio](https://aistudio.google.com/) for the chatbot.
- *(Optional)* a Cloudinary account for image uploads, and a Cloudflare account to deploy the Worker.

### Configuration

1. **Firebase:** the repository includes `lib/firebase_options.dart` and `android/app/google-services.json`. To use your own Firebase project, regenerate them (for example with the FlutterFire CLI) and deploy `firestore.rules` and `firestore.indexes.json`.
2. **Gemini key:** create a `.env` file in the project root:
   ```env
   GEMINI_API_KEY=your_key_here
   ```
   `.env` is git-ignored. The file is loaded as optional, so the app still starts without it; the chatbot then shows a "missing key" error.
3. **Cloudinary:** upload settings are currently set in the source code (profile and medication image services). Configure them for your own account before relying on image uploads.
4. **Cloudflare Worker:** required for SOS and caregiver missed-dose alerts. See [`cloudflare-worker/README.md`](cloudflare-worker/README.md).

> Never commit private credentials. The Gemini key in `.env` is bundled with the app, which is acceptable for a demo only (see [Known limitations](#known-limitations)).

### Run

```bash
flutter pub get
flutter run            # add -d <device-id> to pick a device
```

### Build

```bash
flutter build apk      # or ios / web / windows / macos / linux
```

Reminders and alarms are Android-focused: the alarm bridge is Android-only, and reliable delivery depends on notification permission, exact-alarm permission, and device battery-optimization settings.

---

## Testing

```bash
flutter analyze
flutter test
flutter test --coverage
```

The repository contains 12 test files with about 100 test cases:

| Area | Files | Covers |
|---|---|---|
| Dose logic | `test/dose_item_test.dart` | Time parsing, dose generation, weekday rules, missed grace period, next dose |
| Session routing | `test/core/auth/session_destination_resolver_test.dart` | Login, profile, and role destination decisions |
| Chatbot | `test/features/chat/*` (5 files) | Knowledge router, cards, prompt builder, Gemini service and Cubit, chat page |
| Emergency SOS | `test/features/emergency/*` (5 files) | Model, repository, Cubit (including edge cases), long-press button |

Not yet covered by automated tests: authentication, profile completion, medications, schedule and calendar Cubits, caregiver and connections, notifications and FCM, and settings. Firestore rules and the Cloudflare Worker are not tested either. Manual device testing is needed for reminders, alarms, and push notifications.

---

## Backend: Cloudflare Worker

The Worker in `cloudflare-worker/` handles work that cannot run on the device:

- **SOS:** receives an SOS request, finds accepted caregivers, sends FCM push notifications, writes notification records, and updates the SOS status.
- **Missed doses:** detects doses left unconfirmed and notifies accepted caregivers, creating entries in their notification feed.

The earlier Firebase Cloud Functions in `functions/` are no longer deployed or used.

---

## Data model (Firestore)

| Path | Purpose / main fields |
|---|---|
| `users/{uid}` | Profile: `uid`, `name`, `phone`, `email`, `role`, `ageGroup`, `uniqueId`, `emergencyContact {name, phone}`, `profileCompleted`, `photoUrl`, `activeMode`, FCM token fields, `createdAt`, `updatedAt` |
| `users/{uid}/medications/{id}` | `name`, `dosage`, `times`, `mealRelation`, `frequency`, `weekdays`, `durationDays`, `startDate`, `description`, `instructions`, `imageUrl`, `isActive`, `createdAt` |
| `users/{uid}/doses/{id}` | `medicationId`, `medicationName`, `dosage`, `scheduledAt`, `status`, `takenAt`, `snoozedUntil`, `createdAt`, `updatedAt` |
| `users/{uid}/notifications/{id}` | `type`, `title`, `body`, `patientUid`, `doseId`, `createdAt`, `read` |
| `unique_ids/{uniqueId}` | `uid`, `prefix`, `createdAt` |
| `connections/{id}` | `caregiverUid`, `patientUid`, `patientUniqueId`, `caregiverName`, `status`, `createdAt`, `updatedAt`, `respondedAt` |
| `sos_requests/{id}` | `patientUid`, `caregiverUids`, `status` (`pending`, `sent`, `partiallySent`, `failed`), `createdAt` |

`firestore.rules` restricts profile writes to the owner and lets **accepted** caregivers read the patient data they need. A final catch-all rule denies everything else. The file also contains rules for older root-level collections that current client code may no longer use.

---

## AI assistant

The **Cura AI Assistant** (opened with the robot button) has two jobs: help users find and use app features, and give short general health information in simple language. It never diagnoses and never advises starting, stopping, or changing a medicine or dose.

**How it works**
- One HTTPS call per question to the Gemini `generateContent` endpoint (model `gemini-3.5-flash-lite`, key in the `x-goog-api-key` header, 45-second timeout, no streaming yet).
- A short fixed system prompt defines the role and safety rules; emergencies are sent to local emergency services immediately.
- A local keyword router (English and Arabic) picks up to 2 of the 14 app-knowledge cards, so answers use the real screen and button names in the user's app language. No extra API call is made for this.
- Only the last 6 messages are sent, and output length is capped (512 / 900 / 1400 tokens by detail level) to keep cost low.
- Eight error types (missing key, invalid key, rate limit, server, request, timeout, network, invalid response) show friendly messages with a Retry button.
- A fixed local welcome message in English and Arabic costs no tokens.

**It cannot yet:** see the user's own medications or schedule, save conversations or memory, stream or stop answers, show sources, or answer caregivers' questions about a linked patient.

Code lives in `lib/features/chat/`: `chat_cubit.dart`, `gemini_chat_service.dart`, `chat_prompt_builder.dart`, `app_knowledge.dart`, `app_knowledge_router.dart`, and `chat_page.dart`.

---

## Known limitations

**Security and deployment**
- The Gemini API key is bundled in the app through `.env`. This is for demo use only and must be replaced by a secure backend (verified user, key in a secret store, per-user limits) before release.
- Cloudinary settings are configured in source code and should be reviewed before distributing builds.
- The Gemini free tier has per-minute and per-day limits shared by all users of the project.

**App features**
- Age groups only restrict role selection; there are no separate Child / Adult / Older Adult home screens or greetings.
- The Calendar has a "Dose History" entry whose route is not configured.
- There is no full profile-editing flow after setup (personal details and emergency contact).
- SOS notifies accepted caregivers only, not the profile's emergency contact.
- Users cannot choose a medication start date manually.
- The medication catalog does not show source attribution.
- Some reminder and SOS status messages, and the router's fallback screens, are hardcoded in English instead of the localization files.
- Three route names (`/onbording`, `/profile`, `/persona-home`) are declared but have no mapping in `AppRouter`.
- `UserRole.fromValue` and `AgeGroup.fromValue` fall back to `Patient` and `Child` for unknown values, which can hide invalid stored data.
- Reminder delivery depends on OS permissions, exact-alarm permission, and device power management.

**Chatbot**
- No saved chat history, export, or chat privacy settings; no patient data access.

---

## Roadmap

Planned chatbot work, in order:

1. **Secure AI access** (F1): remove the key from the app; verify the signed-in user, add per-user limits; likely via the existing Cloudflare Worker. Build **streaming, Stop, and Copy** (F2) in parallel.
2. **Persistence:** saved conversations (F3), preferences and memory (F4).
3. **Personal data:** answers from the patient's own records (F5), privacy toggles (F6), caregiver mode (F7).
4. **Trust and safety:** trusted sources and confidence labels (F8), local emergency-phrase detection and safety tests (F9).
5. **Polish:** connection status and feedback buttons (F10); later image understanding, voice, and external health integrations.

App-side improvements: increase test coverage (see [Testing](#testing)), refactor direct Firebase calls out of screens and the large `DoseNotificationService`, finish localization, and add age-specific home experiences.

---

## Further documentation

- [`docs/notification_and_alarm_flows_ar.md`](docs/notification_and_alarm_flows_ar.md): notification and alarm flows (Arabic)
- [`docs/medication_reminder_verification.md`](docs/medication_reminder_verification.md): reminder verification
- [`cloudflare-worker/README.md`](cloudflare-worker/README.md): Worker setup and behavior
- [`functions/README.md`](functions/README.md): retired Firebase Functions
- `CureLink_Project_Documentation_Parts_1-3_FINAL_REVIEWED.pdf`: full project report
