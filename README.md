# AerOS

> A lightweight, atmospheric Debian-based Linux distribution powered by Hyprland and a custom QuickShell / QML desktop environment, built for performance, aesthetics, and local AI integration (in the future)

![Version](https://shields.io)
![Base](https://shields.io)
![Compositor](https://shields.io)
![UI](https://shields.io)

---

## ✨ Key Features

* Custom QuickShell / QML Shell: Hardware-accelerated Wayland interface with smooth animations, weather-driven wallpaper carousels, and dynamic Matugen color theming.
* Melancholic & Liminal Aesthetic: Curated lonely landscapes, ambient soundscapes, and lore-style onboarding experience.
* AeroMind Engine (Local AI): Built-in local LLM orchestration with intelligent VRAM management (planned for v0.3).
* **Hardware Optimization Suite (aeros-*):**
  * Automatic hardware-tier detection for safe overclocking and undervolting.
  * Custom monitor refresh rate overclocking utility (aeros-hz-oc).
  * Low-latency PipeWire audio configuration.
  * Lazy widget loading designed to run smoothly even on 4 GB RAM systems.
* OLED Protection: Built-in pixel-shift and burn-in prevention mechanisms.
* Built-in Productivity: Instant screen OCR and clean system utilities out of the box.

---

## 🖥️ System Requirements

| Component | Minimum | Recommended |
| :--- | :--- | :--- |
| CPU | 64-bit Dual-Core (x86_64) | 4+ Cores (modern AMD / Intel) |
| RAM | 4 GB (with lazy loading & ZRAM) | 8 GB – 16 GB+ |
| GPU | OpenGL 3.3 / Vulkan 1.1 compatible | AMD Radeon / Intel / NVIDIA (Wayland-ready) |
| Storage | 15 GB | 30 GB+ SSD |

---

## 🛠️ Architecture Overview

* Base OS: Debian (minimal netinst foundation)
* Window Manager / Compositor: Hyprland (Wayland)
* Shell & Widgets: QuickShell (Qt6 / QML)
* Audio: PipeWire + WirePlumber
* Theming: Matugen (Material You dynamic palette generation)

---

## 📸 Screenshots

> *Coming soon!*

---

## 📄 License

*not configured yet, but GPLv3*
