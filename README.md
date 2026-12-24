<div align="center">

<img src="assets/icon.png" width="96" alt="iytm icon">

# iytm × SoundVibe

### A fork of [`sdogruyol/iytm`](https://github.com/sdogruyol/iytm) bringing SoundVibe's 17-mode, 6-palette native Direct2D FFT Visualizer and full-atmosphere app themes to the 4.97 MB pure [`iyi`](https://iyi.dev) YouTube Music client — 0% CPU/GPU when idle.

**No Google sign-in, no account, no WebView2, no Electron. Your likes, playlists, history, and visualizer settings stay on your PC.**

<sub>For 64-bit Windows 10 and 11 · Maintained by [`QT-DelayLess`](https://github.com/QT-DelayLess) · [Source](https://github.com/QT-DelayLess/iytm-SoundVibe) · [Releases](https://github.com/QT-DelayLess/iytm-SoundVibe/releases/latest)</sub>

[What's New](#whats-new-in-this-fork) · [Benchmarks](#measured-footprint--benchmarks) · [Install](#install) · [Privacy](#no-sign-in-and-your-data-stays-on-your-pc) · [Build & Test](#build--test) · [Credits](#credits--apache-20-notice)

<br>

<img src="docs/vis-smoothed-blocks.png" width="900" alt="iytm × SoundVibe running 6. Smoothed Blocks with the Midnight Green (Spotify) theme and gravity peak-hold caps">

</div>

---

## What's New in This Fork

This fork keeps every core feature and design principle of [`sdogruyol/iytm`](https://github.com/sdogruyol/iytm) intact and adds a fully native, zero-dependency audio visualizer adapted from [`QT-DelayLess/SoundVibe`](https://github.com/QT-DelayLess/SoundVibe):

- **Dedicated `Visualizer` tab** in the left sidebar **between `History` and `Playlists`** (matching `Home`, `Search`, `Liked songs`, and `History`), plus a quick-toggle button in the player bar. Opens a full-area Direct2D stage with a mode switcher (`<` / dropdown / `>`), a 6-palette theme selector immediately left of the `Gain` slider (`0.4×–3.0×`), album-cover color tinting, light/dark `Gece` theme support, and a compact track title/artist overlay with reserved headroom so tall bars never overlap song metadata.
- **Full app-wide theming (enabled by default):** Choosing any of the 6 palettes transforms the entire window atmosphere — window background, panels, cards, search box, borders, row hover/selected states, primary/play buttons, progress/volume bars, and top panel tint — in both **Dark** and **Light** modes, with automatic WCAG contrast verification across all palettes. Toggle **Apply theme to app** / **Temayı uygulamaya uygula** under **Settings → Appearance** (`vis_app_theme` in `library.json`) to switch back to pure accent-only mode while keeping `iytm Original` pixel-identical to upstream.
- **Pre-volume stereo Float32 FFT pipeline** written in pure `iyi` ([`iytm/visualizer_dsp.iyi`](iytm/visualizer_dsp.iyi)):
  - Taps loudness-evened stereo PCM **before** the output volume curve so low listening volumes keep full visual range.
  - `2048`-sample iterative Radix-2 Cooley-Tukey FFT with a symmetric Hann window (`960`-frame / 20 ms hop at 48 kHz).
  - Thread-safe trig/exp/log math reusing `iytm/opus/fmath` (no non-`Share` lookup tables on the audio thread).
  - `4.0 / N` single-sided + Hann coherent-gain calibration.
  - `64` strictly increasing logarithmic frequency bands (`rms * 0.82 + peak * 0.18`) with perceptual pink-spectrum tilt compensation (`1.0 + 2.4 * frac^1.15`).
  - Asymmetric smoothing (`attack = 0.44`, `release = 0.21`), `35–180 Hz` RMS bass energy, and a `12`-frame rolling history ring buffer.
  - Passed from the audio engine thread to the UI thread exclusively through `kilim`'s `Share`-safe `Inbox(VisFrame)`.
- **Zero-idle-load behavior:** Whenever you leave the `Visualizer` tab, pause playback, wait on buffering, or minimize the window, the audio-thread ring-buffer writes, FFT computation, inbox sends, and 16 ms UI timer stop completely (**0.00% CPU, 0.00% GPU 3D**).
- **Backward-compatible `library.json`:** Existing libraries missing `visualizer`, `vis_gain`, `vis_theme`, or `vis_app_theme` load cleanly with safe defaults (`5`, `1.0`, `0`, `true`) and persist new values across restarts and backups.

### 17 Native Direct2D Visualizer Modes

Implemented in pure `iyi` on `kilim`'s Direct2D `Canvas` ([`iytm/visualizer_widget.iyi`](iytm/visualizer_widget.iyi)) with strict clip boundaries and zero dynamic `Gradient` image-cache churn:

1. **Neon Blocks** — 64 clamped bars with strictly clamped 2-layer neon halo glow, 3-stop vertical coloring, and top edge highlight (`[4 px, 92%]` height clamping; NaN/Inf/negative safe).
2. **Cyber Wave** — Translucent filled spectrum wave with a glowing crest stroke.
3. **Classic Oscilloscope** — Centered waveform oscilloscope with soft glow spine.
4. **Mirror Bars** — 64 symmetric bars mirrored across the horizontal center axis.
5. **Classic Circular Wave** — 12-frame decaying radial spectrum rays around a bass-pulsing center ring.
6. **Smoothed Blocks** *(default)* — 12-frame rolling-average segmented rounded blocks with **gravity-accelerated peak-hold caps** (`0.22 s` hold, `2.8 / s²` gravity, `3.2 / s` terminal velocity).
7. **Fracture Bars** — Segmented bars with deterministic bass-triggered horizontal fracture offsets.
8. **Liquid Oscilloscope** — Cubic Bézier interpolated fluid oscilloscope curve.
9. **Orbital Galaxy** — 3-speed rotating frequency arms (`rot_bass`, `rot_mid`, `rot_high`) with depth fade and organic swirl.
10. **Hyperspace Tunnel** — Concentric depth-scaled audio polygon rings.
11. **Particle Reactor** — Bass-reactive pulsing core with up to 180 physics particles (velocity, drag, gravity).
12. **Classic CRT** — 32 paired-band stepped bars (`10 px` quantization) with a `4 px` scanline overlay.
13. **Synthwave Horizon** — Perspective ground grid, bass-pulsing retro sun, and 48-bar skyline.
14. **Aero Aurora** — Dual counter-drifting translucent FFT aurora ribbons.
15. **Pulse Rings** — 8 concentric frequency-band energy rings with a pulsing core.
16. **Neon DNA** — Dual counter-phased frequency-driven helix strands with energy-reactive rungs.
17. **Spectrum Mountains** — 5 layered historical spectrum ridges drawn back-to-front with depth alpha.

<table>
  <tr>
    <td width="50%"><img src="docs/vis-neon-blocks.png" alt="1. Neon Blocks with the Neon Dream palette" width="100%"></td>
    <td width="50%"><img src="docs/vis-synthwave-horizon.png" alt="13. Synthwave Horizon with the Aero Glass palette" width="100%"></td>
  </tr>
  <tr>
    <td align="center"><sub><code>1. Neon Blocks</code> · <code>Neon Dream</code></sub></td>
    <td align="center"><sub><code>13. Synthwave Horizon</code> · <code>Aero Glass</code></sub></td>
  </tr>
</table>
<p align="center"><sub>Synthetic showcase library, zero personal data.</sub></p>

### 6 Color Palettes & Full App Themes

Applied across all 17 visualizer modes and — when **Apply theme to app** is on (the default) — across the entire app chrome (`vis_theme` and `vis_app_theme` in `library.json`):

| # | Palette | Visualizer Stops (Low → Mid → High) | App Atmosphere (Dark Mode) |
|---|---|---|---|
| 0 | **iytm Original** *(default)* | `Gece` amber accent + cover tint | Pixel-identical upstream `iytm` (`#0d0d0e` / `#151516`, `#f5a623` / `#b76e00` amber + album cover tint) |
| 1 | **Neon Dream** | `#FF006E` → `#8A2BE2` → `#00F0FF` | Deep violet-indigo surfaces (`#0B0716` / `#130D24`), `#FF2E88` magenta primary, `#00E5FF` / `#8A2BE2` cyber accents |
| 2 | **Aero Glass** | `#00AAFF` → `#80D8FF` → `#E8F8FF` | Frutiger Aero / Windows 7 glossy `linear-gradient` glass panels (`#0A1A26` / `#122B3E`), icy translucent `#5CC2F2` specular borders, glossy aqua buttons, and frosted glass visualizer stage |
| 3 | **Midnight Green** | `#148040` → `#1DB954` → `#3DDC84` | Authentic neutral-charcoal Spotify dark UI (`#000000` / `#121212` / `#1F1F1F`, neutral `#262626` borders, `#FFFFFF` / `#B3B3B3` text, `#1DB954` / `#1ED760` green accents) |
| 4 | **Retro Classic** | `#2ECC00` → `#FF6600` → `#FFD700` | Warm dark anthracite-amber (`#100E08` / `#1A160D`), `#FF8C1A` / `#FFD700` / `#2ECC00` retro rack accents |
| 5 | **Album Dynamic** | Cover RGB × `0.8` / `1.2` / `1.5` | Live atmosphere derived from the playing album cover's dominant color with automatic contrast clamping (fallback `#FF2A85` → `#FF7B00` → `#FFD166`) |

---

## Measured Footprint & Benchmarks

Measured on a 16-core Windows host using the release build (`iyi build --release iytm.iyi -o iytm.exe`) with no external runtime installed:

| Metric | Value |
|---|---|
| Release binary (`iytm.exe`) | **4.97 MB** (`5,211,648` bytes) |
| PE subsystem | `2` (GUI window app, no console) |
| WebView2 / Electron / `vcruntime` / `msvcp` DLLs | **None** |
| SHA-256 (current release build) | `5cbc22d86c4932d2cb9b8d2e12a8479a4621c5eafef535e6e64579f4f9695d85` |

| Scenario | Total CPU | 1-Core CPU | GPU 3D (Avg / Peak) | Working Set | Private Memory | FPS / Frame Time |
|---|---|---|---|---|---|---|
| **Home** (idle / visualizer closed) | **0.00%** | **0.00%** | **0.00%** / **0.00%** | `110.44 → 110.13 MB` | `246.66 → 246.05 MB` | 0 FPS |
| **Visualizer** (`Smoothed Blocks` + `Neon Dream`, 50 Hz FFT) | **0.60%** | **9.64%** | **6.12%** / **6.30%** | `115.54 → 111.59 MB` | `226.22 → 231.74 MB` | **39–43 FPS** (`1.6–4.6 ms` avg) |

<sub>Active benchmark ran with synthetic broadband PCM feeding `SpectrumAnalyzer` at 50 Hz and Direct2D rendering continuously for 16.4 s. Working Set declined (`-3.95 MB`), Private memory stabilized after D3D11 swap-chain warm-up, and GPU 3D utilization stayed flat (`5.95%–6.30%`).</sub>

---

## Install

1. Download `iytm.exe` from the [**Releases** page of `QT-DelayLess/iytm-SoundVibe`](https://github.com/QT-DelayLess/iytm-SoundVibe/releases/latest) and open it. That single file is the whole app.
2. **Windows shows a blue SmartScreen warning?** Click **More info**, then **Run anyway**. It asks only the first time.
3. **Done.** Type a song, press `Enter`, and play it. `iytm` registers a Start menu shortcut for Windows' media card.

<img src="docs/shots/run-anyway.svg" width="820" alt="Windows SmartScreen warning in two steps: click More info, then Run anyway">

Windows shows this warning for new unsigned executables; it does not mean malware was detected. On Turkish Windows the buttons are **Ek bilgi** and **Yine de çalıştır**.

<details>
<summary><b>The browser holds the file back</b></summary>

Press `Ctrl` `J` to open downloads and tell the browser to keep the file. In Edge: **⋯**, **Keep**, **Show more**, **Keep anyway**.

</details>

<details>
<summary><b>There is no Run anyway</b></summary>

Smart App Control is enabled — a Windows 11 setting that blocks unsigned apps and allows [no per-app exceptions](https://support.microsoft.com/windows/smart-app-control-faq-285ea03d-fa88-4d56-882e-6698afdb7003). `iytm` cannot run while it is on.

</details>

<details>
<summary><b>Verify SHA-256 before running</b></summary>

Compare your downloaded executable against the published `.sha256` checksum:

```powershell
(Get-FileHash "$HOME\Downloads\iytm.exe").Hash.ToLower()
```

</details>

<details>
<summary><b>Update, move, or uninstall</b></summary>

- **Update:** close `iytm` and replace the old `iytm.exe`. Your library stays intact.
- **Move:** place `iytm.exe` anywhere and launch it once; the Start menu shortcut updates automatically.
- **Uninstall:** delete `iytm.exe`, its Start menu shortcut, `%APPDATA%\iytm` (library), and `%LOCALAPPDATA%\iytm` (cover cache). Exported playlists live in `Music\iytm`.

</details>

---

## Core Features (from `sdogruyol/iytm`)

- **Synced lyrics:** line-by-line highlighting, click any line to seek, one-click copy, also shown on the floating island.
- **Local playlists:** create, reorder, drag-and-drop, import public/unlisted YouTube Music or YouTube playlists by URL, export as M3U.
- **Discovery & playback:** search songs/artists/albums/playlists, personalized local Home, radios, autoplay, gapless playback, optional 2–12 s crossfade, `-14 LUFS` loudness leveling, automatic headphone/device switching, network retry, session restore.
- **Windows integration:** global media keys, Windows SMTC media card & lock screen controls, optional top-of-screen now-playing island, system/light/dark themes, live **English / Turkish** switching.
- **Local listening stats & backup:** 7-day hourly listening heatmap, last 200 played tracks, single-file backup/restore, automatic atomic saves and `.bak` corruption recovery.

<!-- TODO: add dark/light main window screenshots if refreshing docs/shots -->

## No Sign-In, and Your Data Stays on Your PC

`iytm` uses no Google login, no account, and no backend server of its own.

| Who knows | What |
|---|---|
| **Your PC, and nobody else** | Likes, playlists, history, past searches, settings, and visualizer preferences (`%APPDATA%\iytm\library.json`) |
| **YouTube** | What any signed-out visitor sends: search queries, opened/played items, IP address, app language, and Windows region (new visitor per start) |
| **Cloudflare or Google** | DNS-over-HTTPS lookups for YouTube server hostnames |
| **Anyone else** | Nothing — no telemetry, no analytics, no crash reports |

Nothing is sent while typing in the search box (suggestions come from local history). Use **Back up…** in Settings to export your library to one file.

## Keys

| Key | Action |
|---|---|
| `Space` or `Ctrl` `P` | Play or pause |
| `Ctrl` `N` / `Ctrl` `B` | Next / previous |
| `Ctrl` `↑` / `Ctrl` `↓` | Louder / quieter |
| `Ctrl` `M` | Mute |
| `Ctrl` `L` | Like the playing song |
| `Ctrl` `R` | Repeat: off, all, one |
| `Ctrl` `F` | Focus the search box |
| `Ctrl` `Enter` | Play the selected song |

Right-click any song for play next, start radio, go to artist/album, add to playlist, or copy link.

---

## Build & Test

Prerequisites: [`iyi`](https://iyi.dev) **0.22.0** and **Visual C++ Build Tools** (with Windows 10/11 SDK).

```powershell
# Type-check the application
iyi check -f json iytm.iyi

# Run unit, 17-mode render, 1240×780 layout, 6-palette/CSS/WCAG contrast, legacy library, and EN/TR UI tests (15/15)
iyi test -v

# Run during development
iyi run iytm.iyi

# Build the standalone release executable (no console, no VC++ runtime DLL)
iyi build --release iytm.iyi -o iytm.exe
```

See [`docs/development.md`](docs/development.md) for architecture details, environment variables (`IYTM_DATA`, `IYTM_MUSIC`, `IYTM_FPS`, `IYTM_MEM`), and offline `dev/*_check.iyi` checks.

---

## Unofficial

`iytm` is an unofficial personal project, not affiliated with or endorsed by YouTube or Google. It uses InnerTube, the undocumented API behind YouTube Music's clients; YouTube may change it at any time, which can interrupt playback until updated. Calling it may conflict with YouTube's terms of service.

---

## Credits & Apache 2.0 Notice

- **Original client & pure-`iyi` Opus (CELT) decoder:** [`sdogruyol/iytm`](https://github.com/sdogruyol/iytm) (Apache 2.0)
- **Direct2D UI framework & visual design:** [`Tuntii/kilim`](https://github.com/Tuntii/kilim)
- **Visualizer modes & color palettes:** [`QT-DelayLess/SoundVibe`](https://github.com/QT-DelayLess/SoundVibe) (ported from C#/WPF/NAudio to pure `iyi` + Direct2D)

### Summary of Modifications (Apache 2.0 §4(b))

In accordance with the Apache License 2.0, this fork adds and modifies the following files:

- **Added:**
  - `iytm/visualizer_dsp.iyi` — Pure-`iyi` Radix-2 FFT, Hann window, 64-band log mapping, smoothing, gravity peak-hold cap physics, particle/rotation state, and 17 mode / 6 palette definitions.
  - `iytm/visualizer_dsp_test.iyi` — Unit tests for DSP, broadband pop/rock band response, peak-hold gravity, and clamping (8 tests).
  - `iytm/visualizer_widget.iyi` — Native Direct2D `VisualizerWidget` rendering all 17 modes and 6 color palettes.
  - `iytm/visualizer_widget_test.iyi` — Render, frame-delta animation, `1240×780` toolbar layout, 6-palette RGB uniqueness, full-theme CSS parse & WCAG contrast (dark + light), `vis_app_theme` toggle, legacy `library.json`, and EN/TR view-switching tests (7 tests).
- **Modified:**
  - `iytm.iyi` — Wires `win.inbox(VisFrame)` between the engine thread and UI thread.
  - `iytm/engine.iyi` — Adds `Op::Visualizer`, optional `vis_out` parameter, and pre-volume `@vis_stereo` tap (zero work when disabled).
  - `iytm/store.iyi` — Persists `visualizer`, `vis_gain`, `vis_theme`, and `vis_app_theme` (default `true`) with backward-compatible defaults.
  - `iytm/style.iyi` — Adds `ThemeLook`, WCAG contrast/luminance helpers, full-atmosphere palette definitions (Spotify `Midnight Green`, Frutiger Aero `Aero Glass` glossy `linear-gradient` CSS, `Neon Dream`, `Retro Classic`, `Album Dynamic`), and dynamic stylesheet generation while keeping `iytm Original` unchanged.
  - `iytm/ui.iyi` — Adds themed border rendering to `FadePanel#draw` (transparent in `iytm Original`).
  - `iytm/lang.iyi` — Adds English and Turkish strings for the `Visualizer` tab, controls, and app-wide theme toggle.
  - `iytm/icons.iyi` — Adds the `"visualizer"` vector icon.
  - `iytm/main_window.iyi` — Adds the `Visualizer` sidebar tab (between `History` and `Playlists`), full-area stage toolbar, player-bar toggle, **Settings → Appearance** app-theme toggle, dynamic `ThemeLook`/stylesheet/panel-tint syncing, and strict zero-idle-load `sync_visualizer`.
  - `iytm/shots.iyi` — Captures clean Direct2D Visualizer showcase screenshots (`docs/vis-*.png`) using the synthetic fixture library.
  - `.github/workflows/ci.yml` — Adds the `iyi test -v` step.
  - `README.md` — Documents the fork, modes, palettes, benchmarks, screenshots, and credits.
  - `docs/vis-smoothed-blocks.png`, `docs/vis-neon-blocks.png`, `docs/vis-synthwave-horizon.png` — Visualizer showcase screenshots.

`LICENSE` and `THIRD-PARTY.txt` are preserved unmodified. See [`LICENSE`](LICENSE) and [`THIRD-PARTY.txt`](THIRD-PARTY.txt) for full license terms.
