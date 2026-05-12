# Systems Index: Block Blast 复刻版

> **Status**: Approved
> **Created**: 2026-05-12
> **Last Updated**: 2026-05-12
> **Source Concept**: design/gdd/game-concept.md

---

## Overview

Block Blast 是一款纯逻辑的方块放置益智游戏。系统范围小而精：核心是网格数据结构、
方块生成、放置验证、行列消除四个紧密耦合的游戏逻辑系统，外加触控输入、计分、
Game Over 检测。表现层包括 UI 显示、视觉特效和音效。无网络、无存档复杂度、无AI。

---

## Systems Enumeration

| # | System Name | Category | Priority | Status | Design Doc | Depends On |
|---|-------------|----------|----------|--------|------------|------------|
| 1 | Grid System | Core | MVP | Not Started | — | — |
| 2 | Piece Definition | Core | MVP | Not Started | — | — |
| 3 | Touch Input | Core | MVP | Not Started | — | — |
| 4 | Piece Placement | Gameplay | MVP | Not Started | — | Grid, Piece Definition, Touch Input |
| 5 | Line Clear | Gameplay | MVP | Not Started | — | Grid |
| 6 | Score System | Gameplay | MVP | Not Started | — | Line Clear |
| 7 | Piece Generation | Gameplay | MVP | Not Started | — | Piece Definition |
| 8 | Game Over Detection | Gameplay | MVP | Not Started | — | Grid, Piece Definition, Piece Generation |
| 9 | Game HUD | UI | MVP | Not Started | — | Score System, Piece Generation |
| 10 | Game Over Screen | UI | Vertical Slice | Not Started | — | Game Over Detection, Score System |
| 11 | Visual Feedback | UI | Vertical Slice | Not Started | — | Line Clear, Piece Placement |
| 12 | Audio System | Audio | Vertical Slice | Not Started | — | Line Clear, Piece Placement |
| 13 | High Score Persistence | Persistence | Vertical Slice | Not Started | — | Score System |
| 14 | Main Menu | UI | Alpha | Not Started | — | — |
| 15 | Tutorial/Onboarding (inferred) | Meta | Alpha | Not Started | — | Piece Placement, Game HUD |

---

## Categories

| Category | Description |
|----------|-------------|
| **Core** | Foundation data structures and input |
| **Gameplay** | Systems that make the game fun |
| **UI** | Player-facing displays and feedback |
| **Audio** | Sound effects and music |
| **Persistence** | Save/load state |
| **Meta** | Tutorial, settings |

---

## Dependency Map

### Foundation Layer (no dependencies)

1. **Grid System** — 8×8 cell array, occupancy state, coordinate helpers
2. **Piece Definition** — shape templates (relative cell offsets + color)
3. **Touch Input** — drag gesture detection, position tracking

### Core Layer (depends on foundation)

4. **Piece Placement** — validates position, commits piece to grid
5. **Line Clear** — scans grid for full rows/columns, removes them
6. **Piece Generation** — picks 3 random pieces from the definition pool
7. **Score System** — calculates points from clears (combos, multi-line)
8. **Game Over Detection** — checks if any remaining piece fits anywhere

### Presentation Layer (depends on core)

9. **Game HUD** — score display, piece tray, grid visualization
10. **Game Over Screen** — final score, best score, restart button
11. **Visual Feedback** — clear animations, placement glow, particles
12. **Audio System** — placement SFX, clear SFX, combo SFX, BGM

### Polish Layer

13. **High Score Persistence** — local save/load of best score
14. **Main Menu** — start button, settings
15. **Tutorial/Onboarding** — first-play guidance

---

## Recommended Design Order

| Order | System | Priority | Layer | Est. Effort |
|-------|--------|----------|-------|-------------|
| 1 | Grid System | MVP | Foundation | S |
| 2 | Piece Definition | MVP | Foundation | S |
| 3 | Touch Input | MVP | Foundation | S |
| 4 | Piece Placement | MVP | Core | M |
| 5 | Line Clear | MVP | Core | S |
| 6 | Piece Generation | MVP | Core | S |
| 7 | Score System | MVP | Core | S |
| 8 | Game Over Detection | MVP | Core | S |
| 9 | Game HUD | MVP | Presentation | S |
| 10 | Visual Feedback | VS | Presentation | M |
| 11 | Audio System | VS | Presentation | S |
| 12 | Game Over Screen | VS | Presentation | S |
| 13 | High Score Persistence | VS | Polish | S |
| 14 | Main Menu | Alpha | Polish | S |
| 15 | Tutorial/Onboarding | Alpha | Polish | S |

---

## Circular Dependencies

- None found

---

## High-Risk Systems

| System | Risk Type | Risk Description | Mitigation |
|--------|-----------|-----------------|------------|
| Touch Input / Piece Placement | Technical | 拖拽手感和吸附反馈在移动端难以调优 | 早期原型验证，反复迭代 |
| Piece Generation | Design | 随机权重不当会导致游戏过难或过简单 | 参考 Block Blast 出块统计，数据驱动配置 |

---

## Progress Tracker

| Metric | Count |
|--------|-------|
| Total systems identified | 15 |
| Design docs started | 0 |
| Design docs reviewed | 0 |
| Design docs approved | 0 |
| MVP systems designed | 0/9 |
| Vertical Slice systems designed | 0/4 |

---

## Next Steps

- [ ] Design MVP-tier systems (`/design-system [system-name]`)
- [ ] Prototype grid + placement + clear (`/prototype grid-placement`)
- [ ] Run `/gate-check pre-production` when MVP systems are designed
