# Neuro_Note
The app records your voice, sends it to a backend, which converts speech to text and uses AI to figure out what's a task and what's a calendar event, including the dates and times. It then saves everything neatly on your phone, shows it in a calendar view, and reminds you at the right time.


---

## API Design

### POST /process-voice
**Input:** Multipart form-data with audio file (wav or m4a)

**Output:**
```json
{
  "summary": "You have 1 task and 1 event.",
  "tasks": [
    {
      "title": "Finish ML assignment",
      "date": "2026-02-21",
      "time": null,
      "suggested_reminder": "2026-02-20T19:00:00"
    }
  ],
  "events": [
    {
      "title": "Presentation",
      "date": "2026-02-25",
      "time": "15:00",
      "suggested_reminder": "2026-02-25T14:30:00"
    }
  ]
}
```

---

## Database Schema

### Table: tasks
| Column | Type |
|--------|------|
| id | UUID |
| title | TEXT |
| description | TEXT (nullable) |
| type | task / event |
| date | DATE |
| time | TIME (nullable) |
| reminder_time | DATETIME (nullable) |
| created_at | DATETIME |
| is_completed | BOOLEAN |

---

## Full Development Roadmap

| Phase | Description | Status |
|-------|-------------|--------|
| Phase 0 | Planning, architecture, GitHub setup | ✅ Done |
| Phase 1 | Flutter base UI + navigation | ✅ Done |
| Phase 2 | Voice recording integration | 🔄 In Progress |
| Phase 3 | FastAPI backend + Groq AI | ⏳ Pending |
| Phase 4 | SQLite local database | ⏳ Pending |
| Phase 5 | Calendar view | ⏳ Pending |
| Phase 6 | Reminder system | ⏳ Pending |
| Phase 7 | APK build + WhatsApp sharing | ⏳ Pending |
| Phase 8 | On-device AI (fully offline + private) | ⏳ Pending |
| Phase 9 | GitHub open contribution setup | ⏳ Pending |
| Phase 10 | iOS groundwork | ⏳ Pending |

---

## Privacy & Security

- Audio is processed and immediately deleted — never stored permanently
- All task data stays on-device in SQLite
- API keys stored in `.env`, never committed to GitHub
- No user tracking, no ads, no analytics

---

## Future: iOS Support

The codebase is being built Flutter-first to make iOS support straightforward in a future phase. No iOS-specific work is planned until Phase 10.

---

## Contributing

This project is open for contributions. See `CONTRIBUTING.md` for guidelines.

---

## Development Log

---

### Day 1 — May 6, 2026

**Goal:** Set up project from scratch and get a working Flutter app running on a real Android device.

#### What was completed:

**Project Setup**
- Created GitHub repository (public, open source)
- Cloned repo locally to `D:\app\Neuro_Note\`
- Decided on full tech stack: Flutter + FastAPI + Groq (Whisper + Llama 3.3) + SQLite

**Flutter Project Created**
- Created Flutter project inside repo: `mobile_app/`
- Set up full folder structure: `lib/screens`, `lib/widgets`, `lib/models`, `lib/services`, `lib/database`

**Dependencies Added (`pubspec.yaml`)**
- `flutter_sound` — voice recording
- `http` — API calls
- `sqflite` — local SQLite database
- `path_provider` — file paths
- `flutter_local_notifications` — reminders
- `table_calendar` — calendar view
- `permission_handler` — mic + notification permissions
- `intl` — date formatting
- `uuid` — unique task IDs
- `cupertino_icons` — UI icons

**Flutter UI Built (Phase 1)**
- `main.dart` — app entry point, dark theme, Material 3
- `home_screen.dart` — voice recording screen with animated mic button
- `calendar_screen.dart` — calendar view using table_calendar
- `history_screen.dart` — past recordings and tasks screen
- Bottom navigation bar connecting all 3 screens

**Android Configuration**
- Added microphone, internet, notification, boot permissions to `AndroidManifest.xml`
- Fixed `build.gradle` for Java 8 desugaring (required by flutter_local_notifications)
- Enabled core library desugaring
- Set Gradle properties for faster builds (`org.gradle.daemon=true`, parallel builds, 4GB JVM memory)

**Environment Setup**
- Enabled Windows Developer Mode (required for Flutter symlinks)
- Enabled USB Debugging on physical Android device (Vivo V2204, Android 12)
- Connected phone via USB, verified with `flutter devices`
- Set `ANDROID_HOME` and `GRADLE_USER_HOME` environment variables to D drive
- Moved all build tools to D drive to avoid C drive space issues

**Issues Faced & Fixed**
- `pubspec.yaml` duplicate `dependencies:` key — fixed by clean rewrite
- `mkdir -p` not supported on Windows — used individual `mkdir` commands
- NDK download took 15+ mins on first run — normal, one-time only
- C drive filled up completely (0 GB free) — moved Gradle cache and Android SDK to D drive
- `flutter_local_notifications` required Java desugaring — fixed in `build.gradle`
- Gradle connection resets due to unstable network — switching to stable hotspot

#### Current Status:
Flutter app scaffolded and configured. Physical device detected. Resolving final Gradle download issue before first successful build.

#### Next Up — Day 2:
- Complete first successful build and see app on phone
- Phase 2: Wire up real voice recording
- Phase 3: Set up FastAPI backend with Groq API