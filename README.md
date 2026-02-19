# Good Dot

[English] | [中文]

---

## English ver.

### 📝 Description

**Good Dot** is my first practice project using the **Godot Engine 4.6**. It is an extended creation based on the [Godot 4.5 Tutorial Series](https://www.youtube.com/playlist?list=PLVzjdZVCXNTz6ZCs_YcXTlXCZYzTOk-Q3).

While the original tutorial focused on 2D platforming and coin collection, I have redesigned the mechanics to feature **top-down movement** and introduced a **shooting system** with cooldown logic and scene transitions.

### 🚀 Key Features

* **Top-down 8-way Movement**: Replaced the original gravity-based platforming with a smooth top-down control scheme.
* **Shooting Mechanics**: Added a bullet system including bullet instantiation, signal communication, and automatic cleanup.
* **Cooldown System**: Implemented a 3-second shooting cooldown with a dynamic UI countdown.
* **Physics-based Target**: A moving target that bounces between boundaries using `CharacterBody2D` physics.
* **Game Flow**: Complete game loop from Title screen to Gameplay and End screen.

### 🛠️ Tech Stack

* **Engine**: Godot 4.6 (GDScript)
* **Assets**: Simple 2D sprites and custom background layouts.

---

### 💡 How to use

1. Clone this repository.
2. Open `project.godot` with Godot 4.
3. Press `F5` to play!

---

## 中文介紹

## 📝 專案簡介

**Good Dot** 是我學習 **Godot Engine 4.6** 的第一個練習作品。本專案延伸自 [Godot 4.5 基礎教學系列](https://www.youtube.com/playlist?list=PLVzjdZVCXNTz6ZCs_YcXTlXCZYzTOk-Q3)。

在原始教學的「2D 平台跳躍與收集硬幣」基礎上，將遊戲改造成「平面移動」模式，並加入完整的「射擊與冷卻系統」。

### 🚀 核心功能

* **平面八向移動**：取代了原始的重力平台跳躍，改為流暢的平面座標移動。
* **射擊系統**：自定義子彈生成（Instantiation）、信號傳遞（Signals）與自動清理機制。
* **冷卻系統**：實作了 3 秒射擊冷卻時間，並在 UI 上即時顯示倒數。
* **物理動態目標**：使用 `CharacterBody2D` 實作會在牆壁間自動反彈的移動目標。
* **完整流程**：包含標題畫面、遊戲關卡與結束畫面之間的場景切換。

### 🛠️ 開發工具

* **引擎**: Godot 4.6 (GDScript)
* **資源**: 2D 精靈圖與自定義背景配置。

---

### 💡 如何使用

1. 下載此專案。
2. 使用 Godot 4 開啟 `project.godot` 檔案。
3. 按 `F5` 開始運作！

---

