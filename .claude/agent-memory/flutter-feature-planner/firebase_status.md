---
name: Firebase Integration Status
description: Firebase is not yet integrated in the app; no config files, no packages
type: project
---

As of 2026-04-20, Firebase is completely absent:
- pubspec.yaml has NO firebase_core, firebase_messaging, or flutter_local_notifications dependencies (flutter_local_notifications is commented out)
- No google-services.json in android/app/
- No GoogleService-Info.plist in ios/Runner/
- No existing FCM token handling code anywhere in lib/

**Why:** The FCM token registration feature (PUT /api/users/device) is a new greenfield integration.

**How to apply:** Full Firebase setup is required: FlutterFire CLI, google-services.json, GoogleService-Info.plist, gradle plugin additions, Info.plist background modes, and all pub.dev packages must be added from scratch.
