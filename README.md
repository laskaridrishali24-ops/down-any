# DOWNLOAD ANYTHING

Universal video, audio and image downloader for **Windows (.exe)** and **Android phones & tablets (.apk)**.
One Python engine + one responsive UI (phone / tablet / PC layouts) shared by both apps.

```
src/download_anything/   engine (adapters, download manager, SQLite, API server) + ui/ (HTML/CSS/JS)
desktop/run_desktop.py   Windows window (WebView2) -> PyInstaller -> DownloadAnything.exe
android/                 Android app (Chaquopy runs the same Python engine) -> app-debug.apk
tests/                   278 automated tests          tools/   live integration test runner
```

## Get the .exe and .apk (easiest: GitHub Actions)
1. Create a GitHub repository and push this folder.
2. Open **Actions → Build Download Anything → Run workflow** (it also runs on every push).
3. When finished, download the artifacts: `DownloadAnything-windows-exe` and `DownloadAnything-android-apk`.
   The workflow runs the tests first, bundles FFmpeg into the .exe, and builds the APK.

**Install the APK:** copy it to the phone/tablet → open it → allow "Install unknown apps" for your file manager. It is debug-signed, which is fine for personal sideloading (Play Store would need your own release key).

## Build locally
**Windows .exe** (Windows, Python 3.11+): put `ffmpeg.exe` and `ffprobe.exe` into a `bin\` folder (download "essentials" build from https://www.gyan.dev/ffmpeg/builds/), then run `build_windows.bat` → `dist\DownloadAnything.exe`.
**Android .apk** (JDK 17, Android SDK, Gradle 8.7+): `./build_android.sh`.
**Run from source (any OS):** `pip install -r requirements.txt && PYTHONPATH=src python -m download_anything` (opens in your browser).

## FFmpeg setup
Needed for merging video+audio, MP3/FLAC/OPUS/… conversion and MOV/AVI/WebM output. The .exe bundles it. From source, install FFmpeg and put it on PATH (`winget install ffmpeg`, `brew install ffmpeg`, `apt install ffmpeg`) or set `DA_FFMPEG=/path/to/ffmpeg`. Without FFmpeg the app still downloads, in the original format, and says so.
On Android, FFmpeg is not bundled: downloads are saved in their original format and conversion is unavailable.

## What it does
- Paste one/many URLs, playlists, web pages, direct file links or podcast RSS feeds (drag a link onto the window on PC; on Android use the Paste button).
- Detects the site, shows thumbnail/title/duration/size, quality (144p–4K/original), formats (MP4/WebM/MKV/MOV/AVI), audio (MP3/WAV/FLAC/AAC/M4A/OGG/OPUS/WMA at 64–320 kbps), image gallery with filters, select-all, format conversion and duplicate detection.
- Download manager: queue, simultaneous downloads, pause/resume (HTTP Range), cancel, retry, auto-retry, bandwidth limit, history, notifications, restart recovery.
- Built-in browser tab (page reader, link list, media detection, bookmarks, history), settings, 3 languages (EN/HI/ES for navigation).
- 107 websites, each with its own adapter class; compatibility dashboard.

## Honest compatibility policy
- Sites are marked **Supported** only after `tools/run_integration_tests.py` passes against the real website *on your machine* (`python tools/run_integration_tests.py --download`; add URLs in `tools/live_urls.json`). Until then they show **Partially Supported**. Sites needing keys show **API Required**; Netflix/Spotify/Getty etc. show **Unsupported** with the reason.
- yt-dlp-based sites (YouTube, Instagram, TikTok…) change often; the app ships the library, but update it (`pip install -U yt-dlp`, rebuild) when a site breaks. Instagram/Facebook/X frequently require login — those are refused, not bypassed.
- No DRM circumvention, paywall/login/CAPTCHA bypass, cookie use, or private-content access. robots.txt is respected for page reading. Download only what you have the right to.

## Testing
`pip install -r requirements-dev.txt && python -m pytest` — one parametrised test per adapter (107), plus downloader (resume, pause, cancel, retry, drop recovery, concurrency, bandwidth, restart recovery, duplicates), all audio/video/image conversions, corrupted media, DRM/robots refusal, API security and a yt-dlp pipeline test using a fake library. These tests use a local test server and do not touch the internet.

## Known limits
- Android: no background downloading when the app is closed (a foreground service is the next step); files go to the app's folder and the **Save** button copies them to Downloads.
- The built-in "browser" reads pages rather than embedding live sites (embedding would break login/DRM rules anyway).

## Reports
`docs/TEST_REPORT.md` (what passed / what is untested), `docs/SECURITY_AUDIT.md`, `docs/KNOWN_LIMITATIONS.md`.
