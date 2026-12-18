<p align="center" id="top">||||⚓</p>

<p align="center">
  <b>Ulysses RS Caballes - MPV Cinema Config</b>
</p>

<p align="center">
  <a href="https://www.buymeacoffee.com/87g4t2w2v8k">
    <img
      src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png"
      alt="Buy Me a Coffee"
      width="150"
      height="38">
  </a>
</p>

<p align="center">
  <em>A handcrafted cinema engine for MPV.</em><br>
  <em>Uniting neural upscaling, HDR tone mapping, and immersive 3D spatial audio.</em><br>
  <em>Built for precision. Tuned for immersion. Crafted for cinephiles.</em>
</p>

---

## Build & Capabilities
<p align="center">
  <img src="https://img.shields.io/badge/License-GPLv3-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/MPV-v0.42+-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/GPU-Vulkan%20Optimized-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/CONFIG-REMIXABLE-8A2BE2?style=for-the-badge&labelColor=ADFF2F&logo=github&logoColor=black" />
  <img src="https://img.shields.io/badge/Platform-WINDOWS%2011-8A2BE2?style=for-the-badge&labelColor=lightgrey&logo=windows&logoColor=black" />
  <img src="https://img.shields.io/badge/Playback-Cinematic%208K%20HDR-critical?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Shader%20Pipeline-Custom%20GLSL-purple?style=for-the-badge" />
  <img src="https://img.shields.io/badge/PROFILES-Anime%20%7C%20Realism%20%7C%20Sports%20%7C%208K-8A2BE2?style=for-the-badge&labelColor=ADFF2F&logo=github&logoColor=black" />
</p>

---

## What This Configuration Delivers
✓ Vulkan (gpu-next) high-quality video rendering pipeline  
✓ Advanced GLSL shader stack: CuNNy (CNN upscaling), SSimSuperRes, Adaptive Sharpen, Depth Reality Boost  
✓ HDR tone mapping with contrast recovery (BT.2390)  
✓ ICC color-managed playback  
✓ Immersive 3D spatial audio  
✓ Modular profiles for anime, realism, sports, and 8K content  

---

## Performance Notes
<br>

This handcrafted cinema engine for MPV is designed to scale smoothly across a wide range of GPU hardware.
<br>

The playback pipeline has been **tried and tested on hardware as old as the NVIDIA GTX 650**, establishing it as a practical baseline. **A GTX 650-class GPU or newer is strongly recommended. The newer and more powerful the GPU, the better**, with shader complexity, scaling, and output resolution adjusted to match the available GPU performance.
<br>

For older or lower-powered GPUs, lighter shader profiles are recommended, while more powerful GPUs can take advantage of higher resolutions, heavier shader chains, and the full processing pipeline.
<br>

The CuNNy-8x32-DS-Q shader profile is optimized for Windows 11 environments and may cause performance issues (lag or dropped frames) on Linux systems with AMD GPUs.  

Recommended for Linux/AMD setups:   
✓ FSRCNNX-x2_16-0-4-1 → lighter, stable, and cross-platform friendly  
✓ CuNNy-4x32 or CuNNy-2x32 → reduced demand with good perceptual quality  
✓ Hybrid stacks (FSRCNNX + Adaptive Sharpen / Depth Reality Boost) → balance between speed and sharpness  

This ensures smoother playback while preserving visual detail and stability.  

---

## Table of Contents
- [Overview](#overview)  
- [Features](#features)  
- [Demo Clip](#demo-clip)  
- [Screenshots](#screenshots)  
- [Shader Pipeline](#shader-pipeline)  
- [Audio Pipeline](#audio-pipeline)  
- [Profiles](#profiles)  
- [Video Keyboard Function Shortcuts](#video-keyboard-function-shortcuts)  
- [Audio Keyboard Function Shortcuts](#audio-keyboard-function-shortcuts)  
- [Menu & Utility Shortcuts](#menu--utility-shortcuts)  
- [Script Suite](#script-suite)  
- [Installation](#installation)  
- [Common Toggles & Beginner Notes](#common-toggles--beginner-notes)  
- [Optional Add-ons](#optional-add-ons)   
- [MPV + YouTube Integration](#mpv--youtube-integration)  
- [Support](#Support)  
- [Philosophy](#philosophy)  
- [Repo Hygiene](#repo-hygiene)  
- [Final Word](#final-word)  
- [License](#license)  

---

## Overview  

This MPV configuration is engineered for viewers who demand **cinematic fidelity, pristine rendering, and uncompromising visual precision** across everything from anime, films, and sports to 8K HDR.
<br>

Every component is meticulously tuned for **clarity, depth, detail, and lifelike realism**, driven by a custom shader pipeline and Lua automation that dynamically adapts to the content while preserving its cinematic intent.
<br>

**For the ultimate cinematic experience with maximum visual impact, a powerful high-end GPU is strongly recommended.**
<br>

---

## Features

✓ Custom GLSL pipeline for super-resolution, sharpening, depth, and film emulation  
✓ Vulkan-optimized rendering for high-performance playback  
✓ Content-aware profiles (anime, realism, sports, 8K)  
✓ Lua automation for dynamic shader control and recovery  
✓ Clean, modular and remixable architecture  

---

## Demo Clip

[8K MPV Demo Clip](video/ulyssescaballes-8k_video_demo.mkv)

This clip was rendered and played with this configuration, showcasing HEVC Main 10 playback, HDR tone mapping, and full shader fidelity.

---

## Screenshots

![Screenshot 1](images/screenshot1.png)  
*Debanding and tone mapping - smooth gradients, lifelike contrast.*

![Screenshot 2](images/screenshot2.png)  
*Styled subtitles and shader stack delivering cinematic realism.*

---

## Visual Improvements

| Without Config | With Ulysses RS Caballes - MPV Cinema Engine | How |
|---------------|------------------------|------------------|
| Flat colors | Cinematic tone mapping | BT.2390 HDR curve + GAMMA / Perceptual Linearity |
| Aliasing artifacts | Neural upscaling | CuNNy-8x32-DS-Q |
| Washed HDR | Contrast recovery | stucki + debanding |
| Weak audio stage | 3D Spatial audio | Equalizers+ |
---

## Shader Pipeline

1. **Debanding (fade‑aware, error diffusion dithering)**  

2. **Tone Mapping (BT.2390 with contrast recovery)**  

3. **Resampling - 26-tap separable kernel**  

4. **Adaptive Sharpen - linear-light, curve height tuned, overshoot control**  

5. **Depth Reality Boost - perceptual depth cues without halos**  

6. **Vibrant Life - color richness and visual depth enhancement**  

---

## Audio Pipeline

1. **Immersive 3D Spatial Audio**  
   - Virtualized audio rendering for realistic positioning and depth.  
   - Supports optional custom audio datasets via [main.lua].  

2. **EQ Chain**  
   - Bass reinforcement, midrange cleanup, treble clarity, and subharmonic depth.  

3. **Dynamics Control**  
   - Normalization, compression, and limiter for safe playback.  

---

## Profiles
This configuration includes multiple playback profiles tailored to different content types. Each profile adjusts shaders, scaling, tone mapping, and enhancement strength.

### Realism Fidelity  
- Balanced sharpen, depth boost, filmic grain, natural color  
- Super‑resolution, minimal grain, precision tone mapping, GPU-efficient scaling  

### Anime Fidelity  
- Line‑art‑safe sharpen, debanding, gentle vibrancy, light grain  

### Sports Fidelity  
- Motion‑clarity‑oriented sharpen, reduced grain, highlight visibility, clean gradients  

---

## Video Keyboard Function Shortcuts
  
| Shortcut | Function Name | Description |
|---------|----------------|-------------|
| Ctrl + 1 | realism_fidelity | Realism as in baseline configuration. |
| Ctrl + 2 | anime_fidelity | Anime HDR preset. |
| Ctrl + 3 | sports_fidelity | Sports preset. |
| Ctrl + 4 | debug | Debugging overlays. |

## Audio Keyboard Function Shortcuts

| Shortcut | Function Name | Description |
|---------|----------------|-------------|
| F + 9    | pure-mode | Pure Headset Reference Playback |
| F + 10   | cinema-mode | Cinema IMAX-inspired SenseSurround Mode |
| F + 11   | music-mode | Music Live Concert Mode |
| F + 12   | reset-filters | Filters Cleared |

### Menu & Utility Shortcuts

| Key | Action |
|-----|--------|
| O | Open File |
| Y | YouTube Search |
| H | Playback History |
| K | Keybinds Menu |
| V | Video Settings |
| A | Audio Device Selector |
| S | Subtitle Settings |
| P | Screenshot Menu |
| Shift + S | Screenshot / Saved on Desktop |

## Script Suite  
- **shader-recover.lua**  
  Reloads shaders if an error occurs.  

- **profile-auto.lua**  
  Auto-selects profile based on resolution/framerate.  

- **stats-overlay.lua**  
  Displays GPU load, tone mapping status, and active shaders.  

- **subtitle-style.lua**  
  Cinematic subtitle styling.  

- **audio/main.lua**  
  Custom Lua script for handling spatial audio effects and optional audio datasets.  

---

## Installation
**Note:** This configuration uses ***MPV in portable mode***.  

**Settings, scripts, shaders, profiles, and related files are stored inside the portable_config directory alongside mpv.exe.**  

Requirements:  
✓ ***MPV v0.42+***  
✓ ***Vulkan‑capable GPU***  
✓ Compatible 64-bit processor  
✓ ***Windows 11*** (recommended)  

Download ***mpv-x86_64-v3 (Zhongfly builds)***:  
[mpv-x86_64-v3 (Zhongfly builds)](https://github.com/zhongfly/mpv-winbuild/releases)    

1. Open ***File Explorer***  
2. Enable: ***View → Show → Hidden items***  
3. Navigate to ***%APPDATA%***  
4. Create folder named ***MPV***  
5. Extract the ***MPV Zhongfly build*** into this folder  
6. Open the ***installer*** folder then right-click ***updater.ps1*** and select ***Run with Powershell***  
7. Right-click ***mpv-register.bat*** and select ***Run as administrator***  
8. Press ***Win + R*** and enter ***ms-settings:defaultapps***  
9. Scroll down and select app ***mpv***  
10. Set ***default file and link types*** to MPV  
11. Right-click ***updater.bat*** and select ***Run as administrator*** then follow the prompts  
12. Download or clone ***this repository*** and ***extract*** the [`portable_config`](https://github.com/PopeyeURS/ulyssescaballes-mpv.config/archive/refs/heads/main.zip) folder  
13. Place the "***portable_config***" folder here:  
"C:/Users/<user_name>/AppData/Roaming/MPV/***portable_config***"  

```
%APPDATA%\MPV\
│
├── mpv.exe
└── portable_config\
    ├── mpv.conf
    ├── input.conf
    ├── script-opts\
    ├── scripts\
    │   └── main.lua\
    │       
    └── shaders\
        ├── CuNNy-8x32-DS.glsl
        ├── SSim\
        ├── Adaptive_sharpen\
        ├── Depth_reality_boost\
        └── Vibrant-life\

```

14. The configuration is designed around Vulkan rendering. Ensure MPV is configured to use Vulkan:  

```
gpu-api=vulkan
```

15. Double-click any media file and MPV will instantly play it, or play CDs, DVDs, and Blu-ray discs with maximum audio and video quality playback, each time, all the time. Sit back, relax, and enjoy a seamless viewing and listening experience.  
16. Regularly check for MPV updates by right-clicking ***updater.bat*** and selecting ***Run as administrator***. If an update is available, it will be downloaded and installed automatically.
17. For your easy access and convenience, you may create a ***shortcut*** of ***updater.bat*** on your desktop. Right click ***updater.bat***, from the context menu, scroll down and select "***Send to →***", and then finally select "***Desktop (Create shortcut)***".  

---

### Common Toggles & Beginner Notes

| Option                | Setting            | Effect                                                                 |
|-----------------------|--------------------|------------------------------------------------------------------------|
| **Idle Behavior**     | `idle=yes`         | MPV stays open even with no file loaded (useful for drag‑and‑drop).    |
|                       | `idle=no`          | MPV closes automatically after playback (traditional media player feel).|
| **On‑Screen Controller (OSC)** | `osc=no`  | Disables the control bar for a cleaner, cinema‑style look.             |
|                       | `osc=yes`          | Enables the familiar UI with playback controls.                        |
| **Window Border**     | `border=no`        | Removes title bar for a cinema‑style presentation.                     |
|                       | `border=yes`       | Restores standard window controls.                                     |
| **Volume Max**        | `volume-max=130`   | Allows boosting volume beyond 100% (use with care to avoid distortion).|

---

### Optional Add-ons

| Add-on              | Purpose/Benefit                          |
|---------------------|------------------------------------------|
| **Anime4K**         | Stylized upscaling for animation content |
| **FSRCNNX**         | Neural network–based upscaling           |
| **RAVU**            | High‑precision scaling                   |
| **SVP / Motion Interpolation** | Smoother playback for sports and fast motion |
| **External LUTs**   | Custom color grading for cinematic tone  |

---

## MPV + YouTube Integration  
Instructions on how to enable MPV to directly open and play YouTube streams from a web browser **(Applicable only to Firefox-based browsers or on any Firefox based variants)**:  
1. Download and install Firefox or one of its variants. For the best experience, [`Floorp`](https://floorp.app/download) is highly recommended.  
2. Install browser extension: [`ff2mpv (for Windows)`](https://addons.mozilla.org/en-US/firefox/addon/ff2mpv-for-windows/?utm_source=addons.mozilla.org&utm_medium=referral&utm_content=search) from Firefox Browser Add-ons.  
3. Download: [`ff2mpv-master.zip`](https://github.com/eastmarch/ff2mpv/archive/master.zip)  
4. Extract "***ff2mpv-master.zip***" inside [***MPV***] folder.  
5. Open "***ff2mpv-master***" folder, copy "***ytdlProtocol.bat***" then paste it outside "***ff2mpv-master***" folder to sit where "***mpv.exe***" is placed inside [***MPV***] folder, here:  
"C:/Users/<user_name>/AppData/Roaming/MPV/***ytdlProtocol.bat***".  
6. Right click "***ytdlProtocol.bat***", then "***Run as Administrator***" once.  
7. Open YouTube in your Firefox-based browser, right-click on the video stream of your choice. From the context menu, scroll down and select "***Play link in MPV***". If prompted, check the box labeled "***Always allow this extension to open ytdl links***" and then click "***Open Link***". MPV will instantly play the selected YouTube video stream directly with the best audio and video quality playback. Sit back, relax, and enjoy a smooth, immersive viewing experience every time.  

---

### Support  

<div style="text-align: center;">

If this project has been useful to you and you'd like to support its continued maintenance, testing, and documentation, you can do so here:

<div style="display: inline-flex; gap: 12px; align-items: center; justify-content: center;">
  <a href="https://www.buymeacoffee.com/87g4t2w2v8k" target="_blank">
    <img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me a Coffee" style="height: 60px !important; width: 217px !important;">
  </a>
  <a href="https://www.buymeacoffee.com/87g4t2w2v8k" target="_blank">
    <img src="images/qr-code.png" alt="Support me" width="150">
  </a>
</div>

Support is completely optional. The project will remain free and open source under GPLv3.

</div>

---

## Philosophy
This configuration is guided on two core principles:

### Precision  
Every shader, parameter, and filter is chosen with intent - no bloat, no placebo settings.  

### Cinematic Realism  
The complete configuration is optional by design.  

You can:  

✓ Use everything  
✓ Replace individual shaders  
✓ Reduce the processing workload  
✓ Build your own profile  
✓ Adopt only the audio configuration  
✓ Adopt only the video configuration  
✓ Reuse individual scripts  
✓ Remix the entire architecture  

The configuration is a foundation, not a restriction.  

Adopt the full pipeline or integrate only the components you need.  

---

### Repo Hygiene

| Practice                  | Description                                                   |
|---------------------------|---------------------------------------------------------------|
| **No cache files**        | Temporary and automatically generated cache files are excluded.  |
| **No platform clutter**   | Unnecessary operating-system metadata is avoided.     |
| **Clean folder structure**| Configurations, shaders, scripts, and options remain organized. |
| **Human‑readable configs**| Config files are concise, documented, and easy to understand. |
| **Commented shader chains**| Each GLSL filter is annotated for clarity and maintainability. |
| **Versioned updates**     | Clear changelogs accompany every update for transparency.     |
| **Commit intent**         | Every commit message documents purpose, no silent changes.   |

---

## Final Word
***

<div align="center">

*Playback perfection isn’t measured in numbers alone. It’s defined by how it feels.*  
*This hand‑crafted cinema engine reflects my journey toward that feeling.*  
*If it helps you step closer to your own, then it has fulfilled its purpose.*  

**_||||⚓ Ulysses RS Caballes [PopeyeURS]_**  
*Crafting cinema in pixels, one shader at a time.*  

</a>

</div>

***

---

## License  
**[![GPLv3 License](https://img.shields.io/badge/License-GPLv3-blue)](LICENSE)**    
This project is licensed under the GNU General Public License v3.0. Feel free to fork, adapt, and share.

See the [LICENSE](LICENSE) file for details.

---

<p align="center">
  <a href="#top"><b>⬆️ Back to top</b></a>
</p>

