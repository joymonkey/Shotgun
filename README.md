# Shotgun Learner Log

**Shotgun Learner Log** (**Shotgun**) is a 100% offline, privacy-first mobile app built by **JoyMonkey Labs** for parents and supervisors coaching teen learner drivers through their state-mandated supervised driving hours.

> **Website & Docs:** [joymonkey.com/shotgun](https://joymonkey.com/shotgun)  
> **Package ID:** `com.joymonkey.shotgun`

---

## Why Shotgun?

Most supervised driving log apps require account creation, upload teen driving records to cloud servers, or track background GPS routes. **Shotgun Learner Log** is built to be the opposite:

- **100% Offline & Zero Accounts:** No logins, no cloud servers, no ads, and no personal data collected.
- **Zero GPS Tracking:** No location permissions requested—ever. State DMVs/RMVs require logged time and conditions, not a surveillance trail of your teen's movements.
- **Passenger-Seat Coaching Assistant:** Includes a structured **6-Phase, 21-Lesson Driving Curriculum** (see [DrivingCurriculum.md](DrivingCurriculum.md)) with real-time parent coaching cues, 3-level evaluation rubrics (*Needs Help / Proficient / Independent*), and milestone badges.
- **All 50 US States + DC:** Preconfigured state hour requirements with custom target overrides.
- **Offline Household Sharing & Backups:** Export/import driving logs and backups across phones via Quick Share, AirDrop, Email, or local files—without touching a server.
- **Printable Driving Log (PDF):** Generate clean, printable driving logs for parent/guardian certification at the DMV/RMV.

---

## Tech Stack

- **Framework:** Flutter (Android & iOS)
- **State Management:** `provider`
- **Local Storage:** `sqflite` + `shared_preferences`
- **Exports:** `pdf`, `printing`, `csv`, `share_plus`, `file_picker`

---

## Getting Started (Development)

```bash
# 1. Install dependencies
flutter pub get

# 2. Run static analysis
flutter analyze

# 3. Run unit tests
flutter test

# 4. Launch on a connected device or emulator
flutter run
```

---

## Disclaimer

Shotgun Learner Log is an independent coaching and logging tool created by JoyMonkey Labs. It is **not affiliated with or endorsed by** the Massachusetts RMV or any state Department of Motor Vehicles, and it is intended as a practice aid rather than a replacement for certified driver education instruction. Always verify current licensing requirements directly with your state's official `.gov` motor vehicle agency.

---

## License & Source-Available Notice

**Copyright © 2026 JoyMonkey Labs. All Rights Reserved.**

This repository is published publicly as **source-available** software for transparency—so parents, learners, and privacy-conscious users can independently inspect the code and verify that Shotgun Learner Log is 100% offline, collects zero personal data, and requests zero GPS/location permissions.

No open-source license is granted. You are welcome to view, study, and audit the source code and submit bug reports or feedback, but you may not copy, modify, redistribute, repackage, or publish derivative or commercial versions of this application (or use the *Shotgun Learner Log* name, logo, or *JoyMonkey Labs* branding) without prior written permission from JoyMonkey Labs.
