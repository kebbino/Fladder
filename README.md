
<h1 align="center">
  <br>
    <a href="https://github.com/kebbino/Fladder"><img src="https://raw.githubusercontent.com/kebbino/Fladder/refs/heads/custom/icons/production/fladder_macos_icon.png" alt="Fladder" width="200"></a>
  <br>
  Fladder (Custom Fork)
  <br>
</h1>

<h4 align="center">Personal macOS-focused fork of <a href="https://github.com/DonutWare/Fladder" target="_blank">DonutWare/Fladder</a> — a cross-platform Jellyfin frontend built with <a href="https://flutter.dev/" target="_blank">Flutter</a>.</h4>

<p align="center">
  <a href="#custom-fork-changes">Custom Changes</a> •
  <a href="#key-features">Key Features</a> •
  <a href="#screenshots">Screenshots</a> •
  <a href="#download">Download</a> •
  <a href="#credits">Credits</a> •
  <a href="#license">License</a>
</p>

<div align="center">
  
  [![Sync & Build Custom (macOS)](https://github.com/kebbino/Fladder/actions/workflows/sync-and-build-custom.yml/badge.svg?branch=custom)](https://github.com/kebbino/Fladder/actions/workflows/sync-and-build-custom.yml)
  [![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/kebbino/Fladder/total)](https://github.com/kebbino/Fladder/releases/latest)
  [![GitHub Release](https://img.shields.io/github/v/release/kebbino/Fladder?display_name=tag)](https://github.com/kebbino/Fladder/releases/latest)
  [![Upstream](https://img.shields.io/badge/upstream-DonutWare%2FFladder-blue)](https://github.com/DonutWare/Fladder)
  
</div>

## Custom Fork Changes

This fork stays automatically synced with [`DonutWare/Fladder`](https://github.com/DonutWare/Fladder) while maintaining the following macOS improvements on the `custom` branch:

* **YouTube-style macOS Fullscreen & `Esc` behavior**
  * Entering fullscreen in the video player moves the window into its own native macOS Space (desktop).
  * Pressing `Esc` once exits fullscreen while keeping the video playing in the normal window; pressing `Esc` a second time closes the player.
  * Closing, minimizing, or finishing a video on macOS always exits fullscreen back to the normal window instead of leaving the app stuck in fullscreen.
* **1-Click In-App Self-Updater (macOS)**
  * Automatically checks [`kebbino/Fladder` Releases](https://github.com/kebbino/Fladder/releases) (comparing both app version and build number) on launch and every 30 minutes.
  * Update directly inside **Settings → About → Latest releases** using **"Aggiorna e riavvia"** (downloads the `.zip` release, extracts it safely, swaps `Fladder.app` with automatic rollback backup, and relaunches — no manual `.dmg` needed).
  * App Sandbox is disabled in this personal macOS build to allow self-updating.
* **Automated Daily Upstream Sync & Release Builds**
  * `develop` mirrors `DonutWare/Fladder` (`develop`) cleanly.
  * `custom` (default branch) runs [`.github/workflows/sync-and-build-custom.yml`](https://github.com/kebbino/Fladder/blob/custom/.github/workflows/sync-and-build-custom.yml) daily to merge upstream updates and publish a new macOS Release (`.zip` + `.dmg`).



## Key Features

* Play media – Stream or sync content locally to your device
* Manage your library – Refresh content and edit metadata
* Multiple profiles – add multiple users or different servers easily switching between
* Direct, Transcode and Offline playback
* Media segments skipping (Intro/Credits etc.)
* Trickplay support (timeline scrubbing)
* Dark/Light mode and multiple color styles to pick
* Simple comic book format reading support (.cbz, .cbr)
* Sync items for all platforms
* Download items and keep progress in sync
* Keyboard shortcuts
* Adaptive layout for all platforms
* Next-up overview when watching a queue
* Server management
* Seerr/Jellyseerr integration
* Platforms
  - Android + TV
  - Web + Docker
  - macOS
  - Windows 
  - iOS 
  - Linux 
 
## Screenshots
<details close>
  <summary>Mobile</summary>
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Dashboard.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Details.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Details_2.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Favourites.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Library.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Library_Search.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Resume_Tab.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Sync.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Settings.png?raw=true" alt="Fladder" width="200">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Mobile/Player.png?raw=true" alt="Fladder" width="1280">  
</details>

<details close>
  <summary>Tablet</summary>
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Dashboard.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Details.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Details_2.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Favourites.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Library.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Library_Search.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Resume_Tab.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Sync.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Settings.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Tablet/Player.png?raw=true" alt="Fladder" width="1280">   
</details>

<details close>
  <summary>Television</summary>
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Television/Dashboard.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Television/Details.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Television/Favourites.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Television/Library.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Television/Library_Search.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Television/Sync.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Television/Settings.png?raw=true" alt="Fladder" width="1280">  
   <img src="https://github.com/DonutWare/Fladder/blob/develop/assets/marketing/screenshots/Television/Player.png?raw=true" alt="Fladder" width="1280">   
</details>

Web/Desktop [try out the web build!](https://DonutWare.github.io/Fladder)
> [!NOTE]
> The GitHub hosted web build only allows `https` connections. This is a limitation on GitHub's end, for self-hosted versions `http` works fine.

## Planned Features

* Chromecast support
* Improved dPad navigation for non-tv devices
* [And more???](https://github.com/DonutWare/Fladder/discussions/categories/ideas)

## Download

The latest custom macOS builds (`.zip` for in-app auto-updates and `.dmg` for fresh installs) are available on the [releases page](https://github.com/kebbino/Fladder/releases).

For official multi-platform builds (Windows, Linux, iOS, Android, Web, Docker), see the upstream [DonutWare/Fladder releases](https://github.com/DonutWare/Fladder/releases).

*Platform-specific installation and usage instructions can be found [here](https://github.com/kebbino/Fladder/blob/custom/INSTALL.md).*

<a href='https://play.google.com/store/apps/details?id=nl.jknaapen.fladder&pcampaignid=pcampaignidMKT-Other-global-all-co-prtnr-py-PartBadge-Mar2515-1'><img alt='Get it on Google Play' src='https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png' width=250 align='middle'/></a>
<a href='https://flathub.org/apps/nl.jknaapen.fladder'><img alt='Get it on Flathub' src='https://flathub.org/api/badge?locale=en' width=192 align='middle'/></a>

> [!WARNING]
> (Windows) Some flutter applications are marked as false positives by windows defender for more info see [this issue](https://github.com/DonutWare/Fladder/issues/197#issuecomment-2568906874).

## How to Contribute
Interested in contributing? Here are a couple of ways you can help:

### 🐛 Reporting Bugs
- Before reporting a bug, **please ensure** that the issue hasn't been reported already.
- When submitting a bug report, provide detailed steps on how the bug can be reproduced. This will help us to understand and fix the issue faster.
- Bug reports are appreciated and very helpful!

### 🚀 Submitting Pull Requests
- **Pull requests are always welcome!** 
- For new features or large changes, please open a discussion or issue first to ensure that no one else is already working on it.
- **Keep pull requests short and focused**: try to avoid fixing multiple issues in a single pull request. This helps make the review process smoother and quicker.

### 🌐 Translations 
<a href="https://hosted.weblate.org/engage/fladder/">
<img src="https://hosted.weblate.org/widget/fladder/fladder/multi-auto.svg" alt="Translation status" />
</a>

Thank you for helping to make this project better! 🙌


## Credits

* Upstream project: [DonutWare/Fladder](https://github.com/DonutWare/Fladder)
* Built with [Flutter](https://flutter.dev/)

## License

This project is licensed under the GNU General Public License v3.0. More information about the license can be found in [this file](https://github.com/kebbino/Fladder/blob/custom/LICENSE).
