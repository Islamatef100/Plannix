<p align="center"><img src="assets/plannix.png" width="84" alt="Plannix"></p>
<h1 align="center">Plannix</h1>
<p align="center">Plan your workweek, organize what you want to learn, and track your progress on Windows.</p>
<p align="center"><strong><a href="https://github.com/Islamatef100/Plannix/releases/latest/download/Plannix-Setup.exe">Download Plannix for Windows x64</a></strong> · <a href="#quick-install-or-update-with-powershell">Install via PowerShell</a> · <a href="https://github.com/Islamatef100/Plannix/releases">Release notes and checksums</a></p>

Plannix is a desktop planner for people balancing work and independent study. Start with today's tasks on the dashboard, turn a course into a roadmap, and use Focus mode to work through one task at a time. Your workspace lives in a local SQLite database. The core planner works offline without an account.

[Watch the Egyptian Arabic walkthrough (MP4, 1080p)](https://github.com/Islamatef100/Plannix/releases/download/v1.0.2/Plannix-Demo-EG.mp4) · 5 min 18 sec · Sample workspace

![Light theme showing the Saturday-to-Friday workweek, daily tasks and completion status](assets/work.png)

## What's new in [Plannix 1.0.2](https://github.com/Islamatef100/Plannix/releases/tag/v1.0.2)

- Pause or resume one download or a whole playlist. Cancel removes unfinished transfers and partial files, keeping completed videos. Resuming from the last byte depends on the source.
- Play local videos from tasks and Watch queue using Media Player. Playlists start collapsed and can be opened at any time.
- Review daily completion rings in Learning analytics. Click a day to see its tasks.
- Click a desktop reminder to dismiss it and mark it read, or use the read icon in the inbox. Banners close automatically after ten seconds.
- Add WhatsApp to Profile using an international phone number beginning with + and the country code.

![Learning analytics showing weekly percentages and daily progress](assets/analytics.png)

## Install on Windows

### Quick install or update with PowerShell

On Windows 10 or 11 (64-bit), close Plannix and open **Windows Terminal → PowerShell** as your normal user. Paste this command and press Enter.

```powershell
irm https://islamatef100.github.io/Plannix/install.ps1 | iex
```

This runs the [installation script](https://github.com/Islamatef100/Plannix/blob/main/docs/install.ps1) directly from GitHub Pages. Review it first and run it only if you trust this project. The script downloads the latest stable installer, checks its SHA-256 against the release checksum and runs setup silently. The checksum checks file integrity. The installer is unsigned.

On first install, Plannix uses `%LOCALAPPDATA%\Programs\Plannix` and creates a desktop shortcut. Open Plannix from Start. To update, back up your workspace, close Plannix and run the same command again. Setup keeps your installation folder and desktop shortcut preference.

You need the Windows prerequisites listed below. To choose your own folder or skip the shortcut, use the interactive installer.

### Interactive installation

1. Use **Windows 10 or 11 (64-bit)** with [.NET Framework 4.8](https://dotnet.microsoft.com/en-us/download/dotnet-framework/net48) and the [Microsoft Edge WebView2 Evergreen Runtime](https://developer.microsoft.com/en-us/microsoft-edge/webview2/). Install missing prerequisites before going offline.
2. Download [Plannix-Setup.exe for Windows x64](https://github.com/Islamatef100/Plannix/releases/download/v1.0.2/Plannix-Setup.exe). GitHub's automatically generated source archives contain this guide and screenshots.
3. Run the installer. Choose a private folder where your Windows account can write files, select whether to create a desktop shortcut, and review the installation.
4. Open Plannix from the Start menu or the desktop shortcut. For an update, back up your workspace, close Plannix and install into the same folder.

**Installer verification.** This build is unsigned, so Windows may display a publisher warning. Check the download against the SHA-256 checksum attached to the same release. From the folder containing the installer, run this command in PowerShell.

```powershell
Get-FileHash .\Plannix-Setup.exe -Algorithm SHA256
```

## A first week with Plannix

| Where to start | What you can do |
| --- | --- |
| **Dashboard** | Check today's progress across Work and Learning and review the week at a glance. |
| **Work → To-do list** | Choose a day in the Saturday–Friday week. Attach a brief, schedule a meeting or repeat a task while skipping specific weekdays and holidays. |
| **Learning → Plans** | Build a monthly or yearly roadmap with parallel tracks. Open a topic to connect deadlines, tasks and saved resources. |
| **Calendar & Tasks** | Browse previous and upcoming months, see missed days and review tasks and events side by side. |
| **Focus mode** | Start a timer from a task. Pause it or mark the task done while Plannix reminders are quiet. |
| **Media Player** | Open a local video, import a folder, organize playlists and resume progress. Files stay in their original locations. |
| **Profile** | Keep your projects, technical skills, CV and social links together. |

![Dark theme showing a monthly learning calendar, task progress and the selected day](assets/calendar.png)

## Offline and online features

- **Offline** — Tasks, plans, events, reports, attachments, local video playback and local backups work on your PC. Video format support depends on the installed runtime. Keep Plannix running for desktop reminders.
- **Optional online services** — Learning Player uses a YouTube Data API key to list public playlist lessons. The downloader works independently of this key. Only download material you have permission to save. Availability, resolutions and access depend on the provider.
- **Optional Google Drive backups** — Connect your own Google account in Settings to upload or restore a backup. Local backups work independently.

## Shortcuts

| Keys | Action |
| --- | --- |
| Ctrl + N | Add a task in Work or Calendar & Tasks |
| Ctrl + L | Save a link in Channels |
| Ctrl + T | Switch light and dark themes |
| Space | Play or pause local video |
| Enter / Esc | Toggle or exit full screen |
| ← / → | Rewind 10 seconds or skip forward 30 seconds |

## Protect your data

The default installation folder is `%LOCALAPPDATA%\Programs\Plannix`. Your database is stored under `Data\plannix.sqlite` inside the installation folder. **Use Settings → Storage & backups** to save a full copy before moving computers or restoring a workspace. SQLite backups include attachments and local media paths. Back up the video files themselves separately.

The local database and its backups are unencrypted. Store them privately. Never attach a database, CV, credentials or API key to a public issue.

## Feedback

[Report a problem](https://github.com/Islamatef100/Plannix/issues/new) with your Plannix version, Windows version, steps to reproduce and expected behavior. Remove personal details from screenshots before posting.

Created by [Islam Atef](https://github.com/Islamatef100).
