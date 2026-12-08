# Unit 14 Tier A, mobile - Flow Catalogue

On iOS, each first start passes the app's speech explainer.

| Id | Flow | Observable outcome |
|---|---|---|
| NAV-1 | Visit Home, History, Settings and Join | Each screen appears and returns Home (Back; from Join through the menu, since its field holds the keyboard) |
| EXP-1 (iOS) | Explainer: Not now, then Continue | Not now returns Home and asks nothing; Continue leads to the system dialog |
| PERM-1 | Start, allow the microphone | Recording controls appear; the engine started |
| PERM-2 (Android) | Start, deny once, Try again, allow | Denied panel, no Open settings; Try again captions |
| PERM-3 (Android) | Deny until blocked, Open settings, allow there, return, Try again | Blocked panel; Settings opens; Try again captions |
| PERM-4 (iOS) | Deny, then Open settings | Blocked panel; the Settings app opens. iOS ends an app whose permission changes, so the flow stops here |
| CAP-1 | Start, results, Pause, Resume, results, Stop | Captions on screen; control states follow; History opens |
| CAP-2 | After CAP-1, open the row | One session; its transcript view has the expected segment count |
| CAP-3 | Start, Stop with no results | "Nothing recognised" notice; no History row |
| CAP-4 | Two engine errors during a session (the app restarts once) | One combined stop notice; saved segments kept |
| CAP-5 | Inactivity stop | The inactivity notice |
| CAP-6 | Device with no lock: caption and Stop | No History row, no save notice |
| SET-1 | Change display settings, rebuild the app on the same preferences | Values restored |
| SET-2 | Save transcripts off, then caption | No History row |

A Tier A pass claims nothing about real recognition, the microphone signal, the iOS speech-recognition prompt, the real device lock check, language packs, broadcast viewing or the wake lock on hardware.
