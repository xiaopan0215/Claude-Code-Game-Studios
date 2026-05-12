# Game Concept: Block Blast 复刻版

*Created: 2026-05-12*
*Status: Draft*

---

## Elevator Pitch

> 一款移动端方块放置益智游戏：将随机方块拖放到8×8网格中，凑满整行或整列即可消除，在空间耗尽前尽可能获得高分。

---

## Core Identity

| Aspect | Detail |
| ---- | ---- |
| **Genre** | 益智 / 方块放置 (Puzzle / Block Placement) |
| **Platform** | 移动端 (iOS / Android)，竖屏 |
| **Target Audience** | 休闲手游玩家，通勤/碎片时间用户 |
| **Player Count** | 单人 |
| **Session Length** | 5-15 分钟 |
| **Monetization** | 暂未确定（MVP阶段免费无广告） |
| **Estimated Scope** | Small (2-4周, solo) |
| **Comparable Titles** | Block Blast, Woodoku, 1010! |

---

## Core Fantasy

掌控有限空间的策略快感——每一块的放置都是精心计算，当整行整列同时消除、
霓虹光效炸裂的瞬间，获得"完美规划"的满足感。

---

## Unique Hook

当前阶段为基础复刻，后续将加入差异化机制。初版忠实还原 Block Blast 核心玩法，
作为学习项目和未来创新的基础。

---

## Player Experience Analysis (MDA Framework)

### Target Aesthetics

| Aesthetic | Priority | How We Deliver It |
| ---- | ---- | ---- |
| **Sensation** | 2 | 霓虹视觉风格、消除粒子特效、触觉反馈 |
| **Fantasy** | N/A | — |
| **Narrative** | N/A | — |
| **Challenge** | 1 | 空间逐渐紧张的压力曲线、策略深度 |
| **Fellowship** | N/A | — |
| **Discovery** | 4 | 发现最优放置策略 |
| **Expression** | N/A | — |
| **Submission** | 3 | 无时间压力的休闲节奏、随时可放下 |

### Key Dynamics

- 玩家自然学会"预留空间"——为未来可能出现的长条形方块保留通道
- 玩家会优先消除行列来腾出空间，而非贪图短期高分
- 当3个待放方块都很大时，产生紧张的"生存决策"

### Core Mechanics

1. 网格放置系统——将方块拖放到8×8网格的合法位置
2. 行列消除系统——检测并清除满行/满列，计算分数
3. 方块生成系统——随机生成3个不同形状的方块供选择
4. Game Over 检测——判断剩余方块是否还能放入网格

---

## Player Motivation Profile

### Primary Psychological Needs Served

| Need | How This Game Satisfies It | Strength |
| ---- | ---- | ---- |
| **Autonomy** | 自由选择放置位置和顺序，无强制路径 | Supporting |
| **Competence** | 分数增长和连消反馈让玩家感受到策略能力提升 | Core |
| **Relatedness** | 暂无（单人游戏） | Minimal |

### Player Type Appeal (Bartle Taxonomy)

- [x] **Achievers** — 追求高分记录、完美消除
- [x] **Explorers** — 发现最优策略和方块组合
- [ ] **Socializers** — 不适用
- [ ] **Killers/Competitors** — 不适用

### Flow State Design

- **Onboarding curve**: 第一局即教程——网格为空，方块自然引导放置
- **Difficulty scaling**: 随着网格填满，可用空间减少，决策难度自然上升
- **Feedback clarity**: 消除时的视觉爆炸 + 分数跳动 + 连消倍率提示
- **Recovery from failure**: Game Over 后一键重开，零惩罚，立刻再来

---

## Core Loop

### Moment-to-Moment (30 seconds)
观察3个待放方块 → 选择一个 → 拖拽到网格目标位置 → 松手放置 → 
触发消除（如有）→ 获得即时视觉/分数反馈

### Short-Term (5-15 minutes)
放完3个方块 → 刷新新的3个 → 循环。策略目标：保持网格空间充足，
凑满行列触发消除。"再放一轮"的心理驱动持续游玩。

### Session-Level (10-30 minutes)
从空棋盘开始 → 前期轻松积累 → 中期策略规划 → 后期空间紧张 → 
最终 Game Over。一局完整体验约5-15分钟。

### Long-Term Progression
- 刷新个人最高分
- （后期）每日挑战、成就系统、视觉皮肤解锁

### Retention Hooks
- **Curiosity**: 下一组方块会是什么？能不能打破记录？
- **Investment**: 最高分记录不想被自己超越的欲望
- **Social**: 暂无
- **Mastery**: 策略能力的持续提升，"这次我能做得更好"

---

## Game Pillars

### Pillar 1: 随手可玩 (Instant Pick-up)
任何时候拿起手机都能立刻开始玩，无需加载、无需教程。

*Design test*: 如果一个功能需要超过3秒才能开始游戏，砍掉它。

### Pillar 2: 空间策略 (Spatial Strategy)
每一步放置都是对未来空间的投资或消耗，玩家通过规划获得掌控感。

*Design test*: 如果一个机制让放置变成随机碰运气，不要加。

### Pillar 3: 一局再来 (One More Round)
单局短、反馈快、失败无惩罚，让玩家永远想"再来一局"。

*Design test*: 如果一个功能让玩家在失败后感到沮丧而非跃跃欲试，重新设计。

### Anti-Pillars (What This Game Is NOT)

- **不做时间压力**: 不加倒计时或加速机制，保持休闲节奏（妥协支柱1和3）
- **不做社交竞争**: 不加排行榜PvP，避免产生焦虑（妥协支柱3）
- **不做付费墙**: 不卖续命或道具，保持公平体验（妥协支柱1）

---

## Inspiration and References

| Reference | What We Take From It | What We Do Differently | Why It Matters |
| ---- | ---- | ---- | ---- |
| Block Blast | 核心玩法、霓虹视觉风格、8×8网格 | 初版忠实复刻，后续差异化 | 验证品类可行性（长期霸榜） |
| Woodoku | 木质美学、3×3/4×4区域消除变体 | 保持行列消除而非区域消除 | 证明同品类多种变体都能成功 |
| 1010! | 极简UI、无尽模式设计 | 加入更强的视觉反馈 | 证明极简也能留存 |

**Non-game inspirations**: 霓虹灯牌美学、赛博朋克色彩方案

---

## Target Player Profile

| Attribute | Detail |
| ---- | ---- |
| **Age range** | 16-45 |
| **Gaming experience** | 休闲 (Casual) |
| **Time availability** | 碎片时间：通勤、排队、睡前5-15分钟 |
| **Platform preference** | 手机（iOS/Android） |
| **Current games they play** | Block Blast, Candy Crush, 2048 |
| **What they're looking for** | 不费脑但有策略深度的打发时间游戏 |
| **What would turn them away** | 强制广告、复杂教程、需要长时间专注 |

---

## Technical Considerations

| Consideration | Assessment |
| ---- | ---- |
| **Recommended Engine** | Godot 4.6（轻量、免费、移动端导出良好） |
| **Key Technical Challenges** | 触控拖拽手感、方块吸附反馈、消除动画流畅度 |
| **Art Style** | 2D 霓虹/赛博风格，深色背景 + 发光方块 |
| **Art Pipeline Complexity** | Low（几何图形 + 发光shader，无复杂美术资源） |
| **Audio Needs** | Moderate（放置音效、消除音效、背景音乐） |
| **Networking** | None |
| **Content Volume** | 约15-20种方块形状，1个游戏模式 |
| **Procedural Systems** | 方块随机生成（加权随机，避免连续出现过大方块） |

---

## Risks and Open Questions

### Design Risks
- 方块随机生成可能导致"无解局"过早出现，影响体验
- 纯复刻缺乏差异化，长期留存依赖后续创新

### Technical Risks
- 移动端触控拖拽的精度和手感需要反复调优
- 霓虹发光效果在低端设备上的性能表现

### Market Risks
- 品类高度同质化，App Store 发现性差
- 无差异化卖点难以获取自然流量

### Scope Risks
- 视觉特效打磨可能超出预期时间
- 第一次做游戏，对工具链不熟悉可能拖慢进度

### Open Questions
- 网格大小选择8×8还是10×10？→ 原型阶段两者都试，选手感更好的
- 方块生成的随机权重如何设计？→ 参考 Block Blast 的出块频率统计

---

## MVP Definition

**Core hypothesis**: 玩家觉得在8×8网格上拖放方块、消除行列的核心循环有趣且有策略深度。

**Required for MVP**:
1. 8×8 网格棋盘，可视化显示
2. 底部3个随机方块，支持触控拖拽放置
3. 行列满时自动消除 + 分数计算
4. Game Over 检测 + 重新开始

**Explicitly NOT in MVP**:
- 霓虹视觉特效和粒子动画
- 音效和背景音乐
- 最高分持久化存储
- 主菜单和暂停功能

### Scope Tiers

| Tier | Content | Features | Timeline |
| ---- | ---- | ---- | ---- |
| **MVP** | 基础方块集、纯色方块 | 核心放置+消除循环 | 1-2周 |
| **Vertical Slice** | 完整方块集、霓虹风格 | +音效+特效+最高分 | 2-3周 |
| **Alpha** | 全部内容 | +主菜单+暂停+教程 | 3-4周 |
| **Full Vision** | 多模式、皮肤 | +每日挑战+成就+差异化机制 | 2-3月 |

---

## Visual Identity Anchor

- **视觉方向**: 霓虹赛博 (Neon Cyber)
- **一句话视觉规则**: 深色背景上的发光几何体，所有交互元素都带有光晕
- **支撑原则**:
  - 高对比度：深色底 + 亮色方块，确保可读性（测试：截图缩小到50%仍能分辨每个格子）
  - 动态光效：消除时光线爆发，放置时柔和脉冲（测试：关掉特效后游戏是否感觉"死"了）
  - 色彩编码：每种方块形状对应固定颜色，建立视觉记忆（测试：玩家能否不看形状只看颜色识别方块）
- **色彩哲学**: 深蓝/深紫背景，方块使用青、粉、橙、绿等高饱和霓虹色

---

## Next Steps

- [ ] 配置引擎和技术栈 (`/setup-engine`)
- [ ] 创建视觉风格指南 (`/art-bible`)
- [ ] 分解系统依赖 (`/map-systems`)
- [ ] 编写各系统GDD (`/design-system`)
- [ ] 创建架构决策 (`/create-architecture`)
- [ ] 原型验证核心循环 (`/prototype grid-placement`)
- [ ] 规划第一个冲刺 (`/sprint-plan new`)
