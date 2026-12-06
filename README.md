<a name="readme-top"></a>
<div align="center">

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![Release](https://img.shields.io/github/v/release/ghahremany/tor-control-panel-improved?style=for-the-badge)](https://github.com/ghahremany/tor-control-panel-improved/releases)
[![Stars](https://img.shields.io/github/stars/ghahremany/tor-control-panel-improved?style=for-the-badge)](https://github.com/ghahremany/tor-control-panel-improved/stargazers)
[![Downloads](https://img.shields.io/github/downloads/ghahremany/tor-control-panel-improved/total?style=for-the-badge)](https://github.com/ghahremany/tor-control-panel-improved/releases)

</div>

<div align="center">
  <a href="https://github.com/ghahremany/tor-control-panel-improved"><img src="images/common/tcp-logo.png" alt="Logo" width="80" height="80"></a>
  <h3 align="center">Tor Control Panel — Improved Fork</h3>
  <p align="center">
    Portable Windows GUI for the Tor Expert Bundle · bug fixes, new features and a full Persian translation
    <br /><br />
    Language:
	  <a href="https://github.com/ghahremany/tor-control-panel-improved#readme-top">English</a> ·
      <a href="https://github.com/ghahremany/tor-control-panel-improved/blob/main/README.fa.md#readme-top">فارسی</a> ·
      <a href="https://github.com/ghahremany/tor-control-panel-improved/blob/main/README.ru.md#readme-top">Русский</a>
  </p>
</div>

> **This is a community fork** of [abysshint/tor-control-panel](https://github.com/abysshint/tor-control-panel).
> It is an independent project and is **not** affiliated with The Tor Project.

## Table of contents

* [Overview](#overview)
* [What is new in this fork](#what-is-new-in-this-fork)
* [System Requirements](#system-requirements)
* [Program Features](#program-features)
* [Screenshots](#screenshots)
* [Download](#download)
* [Project Build](#project-build)
* [Privacy](#privacy)
* [License](#license)
* [Links](#links)

## Overview
<u>Tor Control Panel</u> (TCP) is a free and simple GUI tool for configuring, managing and monitoring the operation of the [Tor Expert Bundle](https://www.torproject.org/download/tor/) on Windows. The program works by editing configuration files, parsing the local descriptor cache, and sending requests / receiving responses through the Tor control port. It has a clear, intuitive interface that helps you get more out of the Tor network with minimum effort.

This fork keeps the original portable, no-installer philosophy and adds a set of correctness fixes, usability features and a complete Persian localization.

## What is new in this fork
* **Lock current circuit** — keep the exit circuit you are using instead of letting the idle timer rotate it (requested in upstream issue [#38](https://github.com/abysshint/tor-control-panel/issues/38)).
* **Background bridge-list download** — fetch a bridge list from any URL through the configured proxy/SOCKS, with change detection and a Tor restart only when the list actually changed (upstream issue [#16](https://github.com/abysshint/tor-control-panel/issues/16)).
* **`MaxCircuitDirtiness` is honoured** — the idle timer now rotates the exit circuit when there are no active streams, and the interval is applied when options change.
* **Per-destination stream isolation** — optional `IsolateDestAddr IsolateDestPort` on the SOCKS port, plus `AutomapHostsOnResolve` for `.onion` name mapping.
* **Complete Persian (فارسی) translation** — all interface messages and the country-name table.
* **Robustness fixes** — 12 small but real bugs fixed (BOM handling, CIDR comparison, target parsing, hash validation, bounds checks, process execution, and more).
* **“Change Circuit” is proxy-independent** — the circuit change no longer depends on the HTTP proxy setting.
* **Clearer tray menu** — network options are grouped in their own submenu.

See [IMPROVEMENTS.md](IMPROVEMENTS.md) for the full technical changelog and [improvements.patch](docs/downloads/improvements.patch) for the exact diff against upstream.

<p align="right">[<a href="#readme-top">↑ Up</a>]</p>

## System Requirements
* Operating system: Windows 7 and above
* Tor version: 0.4.9 or newer (0.4.8 reached end of life in September 2026)

> Note: the program can run on Windows XP and Vista, however `tor` and pluggable transports from the official Tor Expert Bundle no longer support these operating systems.

<p align="right">[<a href="#readme-top">↑ Up</a>]</p>

## Program Features
* Connect to the Tor network via bridges and a proxy server
* Choose nodes not only by country, but also by hash, IP address and CIDR mask
* Reset Guard nodes
* Scan relays for port reachability and measure ping
* Manage hidden services
* Use selected Entry nodes as Vanguards
* Add and configure pluggable transports
* Extract displayed data as text lists
* Save and load your Entry, Middle, Exit and Exclude node lists
* Automatic node selection based on user settings
* Run multiple copies of the program with different profiles
* Show the Tor message log and save it to a file
* Configure Tor to work in server mode (Exit Node, Relay, Bridge)
* View information on all nodes of the current consensus (nickname, IP, country, version, consensus weight, ping, …)
* Filter, search and sort nodes
* View and close circuits / active connections
* Display traffic statistics as a graph and as numbers
* Convenient bridge management (caching, exclusion, priority selection)
* Portable: no installer, works where it was launched
* Visual themes
* Multilingual interface (English, فارسی, Deutsch, 中文, Español, Русский) with the ability to add new localizations

<p align="right">[<a href="#readme-top">↑ Up</a>]</p>

## Screenshots
<table border="0">
  <tr align="center">
    <td><img src="images/english/tcp-options-general.png" alt="Options — General"></td>
    <td><img src="images/english/tcp-options-network.png" alt="Options — Network"></td>
    <td><img src="images/english/tcp-options-filter.png" alt="Options — Filter"></td>
    <td><img src="images/english/tcp-options-server.png" alt="Options — Server"></td>
  </tr>
  <tr align="center">
    <td><img src="images/english/tcp-circuits.png" alt="Circuits and streams"></td>
    <td colspan="2"><img src="images/english/tcp-status.png" alt="Status and traffic"></td>
    <td><img src="images/english/tcp-relays.png" alt="Relay browser"></td>
  </tr>
  <tr align="center">
    <td><img src="images/english/tcp-options-hs.png" alt="Options — Onion services"></td>
    <td><img src="images/english/tcp-options-lists.png" alt="Options — Lists"></td>
    <td><img src="images/english/tcp-options-other.png" alt="Options — Other"></td>
    <td><img src="images/english/tcp-log.png" alt="Log"></td>
  </tr>
</table>

### Mockups — what the new features look like
The images below are **labeled mockups** (rendered from the interface design, not captured from a running build). They show the new elements added by this fork.

<table border="0">
  <tr align="center">
    <td><img src="docs/assets/mockup-tray-menu.png" alt="Tray menu mockup"></td>
    <td><img src="docs/assets/mockup-network-options.png" alt="Network options mockup"></td>
  </tr>
  <tr align="center">
    <td><img src="docs/assets/mockup-bridge-download.png" alt="Bridge download mockup"></td>
    <td><img src="docs/assets/mockup-fa-ui.png" alt="Persian interface mockup"></td>
  </tr>
</table>
<p align="right">[<a href="#readme-top">↑ Up</a>]</p>

## Download
The latest release is published on GitHub:

* **Releases:** <https://github.com/ghahremany/tor-control-panel-improved/releases>
* **Source (ZIP):** <https://github.com/ghahremany/tor-control-panel-improved/archive/refs/heads/main.zip>
* **Source (TGZ):** <https://github.com/ghahremany/tor-control-panel-improved/archive/refs/heads/main.tar.gz>
* **Change-set patch:** [docs/downloads/improvements.patch](docs/downloads/improvements.patch)

A prebuilt Windows `.exe` is **not** shipped in the repository: TCP is a Delphi/VCL application and must be compiled with Delphi 11.3 CE on Windows. The release therefore contains the full source, the patch and a one-command build script (`build.bat` / `build.ps1`). See [Project Build](#project-build).

<p align="right">[<a href="#readme-top">↑ Up</a>]</p>

## Project Build
1. Install the IDE [Delphi 11.3 CE](https://www.embarcadero.com/en/products/delphi/starter/free-download).
   > Warning! Building the project in other versions of Delphi has not been tested and may lead to unexpected results.
2. Download and install the Delphi library [Ararat Synapse](https://sourceforge.net/p/synalist/code/HEAD/tree/trunk/).
   * Create a folder **Synapse** and extract the files from `synalist-code-r000-trunk.zip` into it, for example `C:\Program Files (x86)\Embarcadero\Studio\22.0\source\Synapse`.
   * Open Delphi Options and add `$(BDS)\source\Synapse` to **Library path** and **Browsing path** for Windows 32-bit and 64-bit: `[Tools] → [Options] → [Language] → [Delphi] → [Library]`.
3. Build with one command from the repository root:

   ```bat
   build.bat Win32 Release
   :: or: build.bat Win64 Release
   ```

   The script locates `rsvars.bat`, runs MSBuild on `source\TorControlPanel.dproj` and copies the result to `TorControlPanel-Improved-<platform>-<config>.exe`.

   You can also open `source\TorControlPanel.dproj` in the IDE, select a platform and press **Run**.
4. Unpack the [Tor Expert Bundle](https://www.torproject.org/download/tor/) next to the executable. TCP finds `tor.exe` automatically — no installer, no registry, fully portable.

<p align="right">[<a href="#readme-top">↑ Up</a>]</p>

## Privacy
The program does not have direct access to transmitted user data, does not require administrator rights, does not change any operating system settings (including the system proxy server), and does not collect usage statistics. It only talks to the Tor control port on `127.0.0.1` and reads local files.

## License
This program is free software and distributed under the [MIT license](LICENSE). The original project is Copyright © 2020-2026 abysshint & contributors.

## Links
* [Upstream project](https://github.com/abysshint/tor-control-panel)
* [Tor Manual](https://man.archlinux.org/man/tor.1)
* [Tor Specifications and Proposals](https://gitlab.torproject.org/tpo/core/torspec)
* [Tor Project Distribution Server](https://dist.torproject.org/)
* [Tor Project File Archive](https://archive.torproject.org/tor-package-archive/)
* [Fresh GeoIP databases](https://tpo.pages.torproject.net/network-health/metrics/geoip-data/)
* [Current version of Tor Expert Bundle](https://www.torproject.org/download/tor/)
<p align="right">[<a href="#readme-top">↑ Up</a>]</p>
