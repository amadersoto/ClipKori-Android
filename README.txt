ClipKori for Android - README
=============================

This package builds an Android APK (installable app) of ClipKori.
The APK is built for free by GitHub, so you do not need Android Studio.

BUILD THE APK (about 5-8 minutes, once)
  1. Create a free account at github.com and make a NEW repository
     (name: clipkori-android, can be Private).
  2. Unzip this package. On the repository page click "Add file" > "Upload files"
     and drag in EVERYTHING inside the unzipped folder:
        www/  scripts/  .github/  package.json  capacitor.config.json  .gitignore
     IMPORTANT: the ".github" folder is hidden on some systems. If your uploader
     skips it, create the file .github/workflows/build-apk.yml on GitHub with
     "Add file" > "Create new file" and paste the contents of that file.
  3. Click "Commit changes". The build starts by itself.
  4. Open the "Actions" tab > "Build Android APK" > wait for the green check.
     (You can also start it with "Run workflow".)
  5. Open the finished run, scroll to "Artifacts" and download "ClipKori-apk".
     Unzip it to get app-debug.apk.
  6. Copy app-debug.apk to your phone, open it, and allow "Install unknown apps"
     when Android asks.

USE
  Rotate the phone to landscape for the best view.
  Media   Opens the media panel. Tap a file to add it to the timeline.
  Edit    Opens the properties of the selected clip.
  Drag the red playhead with your finger. Drag clips to move them.
  Export  Renders the video inside the app, then opens the Android share sheet
          so you can save it to Files/Gallery or send it anywhere.
          Audio-only export (WAV / M4A) works the same way.
  Voice record asks for microphone permission the first time.

DIFFERENCES FROM THE WINDOWS VERSION
  - Export uses the built-in WebCodecs engine. The FFmpeg engine exists only on Windows.
    Speed depends on your phone's hardware video encoder.
  - Projects remember the timeline, but Android cannot reopen media files by path.
    After opening a project or restoring a session, re-add the media with "Add files"
    (use the same files) and the clips reconnect automatically.
  - Very long or 4K projects can run out of memory on phones. Prefer 720p or 1080p.
  - This APK has not been tested on a real phone yet. If something does not work,
    send me the exact message or a screenshot.

PHONE REQUIREMENTS
  Android 8+ with a recent Android System WebView / Chrome (version 94 or newer).
