# Abdullah Cricket Live Studio

Flutter Android project scaffold for the Abdullah Cricket Live Studio.

## Current build (0.1)
This is a **UI prototype**, not a working broadcaster yet.
It includes:
- Broadcast settings UI (Facebook / YouTube / Custom RTMP)
- Quality and FPS selectors
- Four independently switchable overlay controls
- Four popup panel controls
- Four static image slots (placeholder UI)
- Studio preview mockup

## Not connected yet
- Android camera capture
- Video compositing of HTML/CSS overlays
- RTMP/RTMPS encoder and actual network streaming
- Image picker, drag/resize/position
- Remote controller / Firebase sync

Do not enter a real stream key into this prototype. The stream key field is only a UI placeholder.

## Build
Use Flutter 3.24+ and run:
```bash
flutter pub get
flutter build apk --release
```
The Codemagic workflow is in `codemagic.yaml`.
