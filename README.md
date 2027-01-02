<p align="center"><img src="assets/plannix.png" width="84" alt="Plannix"></p>
<h1 align="center">Plannix</h1>
<p align="center">Plan your workweek, organize what you want to learn, and track your progress on Windows, Linux and macOS.</p>
<p align="center"><strong><a href="#download-plannix-210">Download for Windows, Linux or macOS</a></strong> · <a href="#quick-install-or-update-with-powershell">Windows PowerShell</a> · <a href="#install-on-linux">Linux Terminal</a> · <a href="#install-on-macos">Mac Terminal</a></p>

Plannix is a desktop planner for people balancing work and independent study. Start with today's tasks on the dashboard, turn a course into a roadmap, and use Focus mode to work through one task at a time. Your workspace lives in a local SQLite database. The core planner works offline without an account.

[Watch the Egyptian Arabic walkthrough (MP4, 1080p)](https://github.com/Islamatef100/Plannix/releases/download/v1.0.2/Plannix-Demo-EG.mp4) · 5 min 18 sec · Sample workspace

## Download Plannix 2.1.0

| Operating system | Installer | Installation |
| --- | --- | --- |
| Windows 10 or 11, x64 | [Plannix-Setup.exe](https://github.com/Islamatef100/Plannix/releases/download/v2.1.0/Plannix-Setup.exe) | [Windows setup](#install-on-windows) |
| Ubuntu or Debian desktop, x64 | [Plannix-linux-amd64.deb](https://github.com/Islamatef100/Plannix/releases/download/v2.1.0/Plannix-linux-amd64.deb) | [Linux setup](#install-on-linux) |
| macOS, Apple Silicon | [Plannix-macOS-arm64.pkg](https://github.com/Islamatef100/Plannix/releases/download/v2.1.0/Plannix-macOS-arm64.pkg) | [Mac setup](#install-on-macos) |
| macOS, Intel | [Plannix-macOS-x64.pkg](https://github.com/Islamatef100/Plannix/releases/download/v2.1.0/Plannix-macOS-x64.pkg) | [Mac setup](#install-on-macos) |

[Release notes](https://github.com/Islamatef100/Plannix/releases/tag/v2.1.0) · [SHA-256 checksums](https://github.com/Islamatef100/Plannix/releases/download/v2.1.0/SHA256SUMS.txt)

**New in 2.1.0**  Plannix now works in English and Egyptian Arabic. English is the default. Open **Settings → Interface language → العربية** to move the sidebar to the right and switch the calendar, forms and reminders to Arabic. The choice is saved offline with your workspace.

<div dir="rtl" lang="ar-EG">

**عايز تستخدم Plannix بالعربي؟** افتح الإعدادات واختار «العربية» من «لغة الواجهة». ولو حابب ترجع للإنجليزي، اختار English من نفس المكان. مش محتاج تعيد تشغيل البرنامج.

</div>

![Plannix in Arabic with a right-to-left task calendar](assets/arabic.png)

Plannix runs on Windows, Linux and macOS. The app includes its own desktop runtime and SQLite service. No separate Electron, Node.js or .NET SDK installation is needed.

**Upgrading from Windows 1.x?** Make a full SQLite backup in Settings, close Plannix and keep the same installation folder. Your existing workspace stays in place. The PowerShell command below also installs the latest release.

The Windows and Linux packages are unsigned. The Mac application is ad-hoc signed, without Apple notarization or a signed installer certificate. Your operating system or administrator may block installation. Check the published checksum before running a package. A checksum verifies the download's integrity and does not prove publisher identity.

![Light theme showing the Saturday-to-Friday workweek, daily tasks and completion status](assets/work.png)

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

1. Use **Windows 10 or 11 (64-bit)** with [.NET Framework 4.8](https://dotnet.microsoft.com/en-us/download/dotnet-framework/net48). Install missing prerequisites before going offline.
2. Download [Plannix-Setup.exe for Windows x64](https://github.com/Islamatef100/Plannix/releases/download/v2.1.0/Plannix-Setup.exe). GitHub's automatically generated source archives contain this guide and screenshots.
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

## Install on Linux

Close Plannix and run this in Terminal as your normal user on an x64 desktop with Bash, curl, APT and sudo.

```bash
curl -fsSL https://islamatef100.github.io/Plannix/install.sh | bash
```

The [installer script](docs/install.sh) checks the system architecture and the latest package checksum before calling APT. Review the script before running it. Use the same command for updates.

**Manual option**

Download the amd64 Debian package. In a terminal opened in the download directory, compare the printed SHA-256 value with the release checksum, then install with APT.

```bash
sha256sum Plannix-linux-amd64.deb
sudo apt install ./Plannix-linux-amd64.deb
```

Launch Plannix from the applications menu or run `plannix` as your normal user. The app is installed under `/opt/Plannix`. This package targets Debian-based x64 desktops. The packaged app was tested on Ubuntu 24.04.

## Install on macOS

Close Plannix and paste this into Terminal as your normal user.

```bash
curl -fsSL https://islamatef100.github.io/Plannix/install.sh | bash
```

The [installer script](docs/install.sh) selects Apple Silicon or Intel, verifies the latest package checksum and calls the system installer with sudo. Review the script before running it. Use the same command for updates. Your Mac may block this unsigned package.

**Manual option**

In **Apple menu → About This Mac**, choose the arm64 package for an Apple chip or the x64 package for an Intel processor. Check the installer hash in Terminal with `shasum -a 256` followed by the downloaded filename. If your Mac permits the package, open it and follow the installer to install Plannix in Applications.

## Move to another computer

1. In Settings, make a **full SQLite backup**. JSON exports omit attachment contents.
2. Transfer the backup privately. Install Plannix on the new device, back up any existing destination workspace, then restore the transferred database. Restore replaces the destination workspace.
3. Copy local video files separately and locate moved files in Media Player. Update paths in tasks and Watch queue. Unfinished downloads and device-specific settings stay on the original computer.
4. Reconnect Google services and re-enable any backup schedules on the new device.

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

On Windows, the default installation folder is `%LOCALAPPDATA%\Programs\Plannix`. Your database is stored under `Data\plannix.sqlite` inside that folder. On Linux the database normally lives under `~/.config/Plannix/Data`. On macOS it normally lives under `~/Library/Application Support/Plannix/Data`. Check Settings for the exact path. **Use Settings → Storage & backups** to save a full copy before moving computers or restoring a workspace. SQLite backups include attachments and local media paths. Back up the video files themselves separately.

The local database and its backups are unencrypted. Store them privately. Never attach a database, CV, credentials or API key to a public issue.

## Feedback

[Report a problem](https://github.com/Islamatef100/Plannix/issues/new) with your Plannix version, Windows version, steps to reproduce and expected behavior. Remove personal details from screenshots before posting.

Created by [Islam Atef](https://github.com/Islamatef100).
