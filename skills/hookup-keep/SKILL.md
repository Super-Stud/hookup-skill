---
name: hookup-keep
description: Multi-target WeChat CRM, per-person Markdown dossiers, A/B/C/D live progress dashboard, and re-meetup pacing. Supports optional local read-only weflow-cli integration and falls back cleanly to pasted chats or screenshots.
license: MIT
metadata:
  role: leaf
  suite: hookup-skill-v3
---

# 持续维护与复约（多目标进度表与单人档案）

同时跟进 A、B、C、D 几个人时，集中维护每个人的独立 `.md` 档案和一张总进度表，看清实时状态、上次谁主动、隔了几天、今天该发哪句或该停掉谁。也负责见面后的隔天复约与固定轻松关系节奏。

## 本地存储隔离与隐私规则（硬规则）

- 用户个人五行档案只存在 `~/.hookup-skill/self-profile.md`（城市、预算、说话习惯、是否独居、作息）。
- 总进度表只存在 `~/.hookup-skill/dashboard.md`。
- 每个人的独立档案只存在 `~/.hookup-skill/people/<代号或微信昵称>.md`，按 `assets/person-profile.md` 模板创建与增量更新；放弃或冷掉的人移到 `~/.hookup-skill/archive/`。
- 严禁把任何聊天记录、联系人名字、进度表或单人档案写进 skill 仓库目录，防止更新丢数据或误推上 GitHub。
- 单人档案只用代号或微信昵称，不记录对方真实全名、手机号、家庭住址、身份证号，也不存放私密原图。

## 取数模式（双轨自动降级）

本 skill 不包含任何微信数据库解密代码。

1. 可选本机只读 CLI 模式（检测到本机已安装 `weflow-cli` 时启用）：
- 先让用户确认要读取的联系人白名单（例如 A、B、C、D），绝不私自扫描全量聊天库。
- 仅运行只读命令拉取最近记录：
  - `weflow-cli sessions`（核对最近会话名）
  - `weflow-cli messages "联系人A" -n 20 --json`（拉单人最近 20 条）
  - `weflow-cli export-batch json --batch "A,B,C,D"`（批量拉白名单）
- 只做读取、更新单人 `.md` 与计算进度，不自动代发任何微信消息。

2. 默认降级模式（本机未装 `weflow-cli` 或用户不想接本地库时）：
- 直接接收用户粘贴的聊天文字、导出的 txt/json/markdown 摘要，或微信聊天截图。
- 每次输入新记录后，先增量更新对应人的 `~/.hookup-skill/people/<代号或微信昵称>.md`，再刷新 `~/.hookup-skill/dashboard.md`。

## 单人档案增量更新规则

每次新增聊天记录或见面反馈，只更新变化部分，不覆盖旧时间线：
- 基础线索与外形备注：用户补充后写入，保持简短客观。
- 聊天梗与偏好：随聊随记具体吃喝、音乐、宠物、忌口和雷区，防止多线聊天串台。
- 进展时间线：按日期追加一行摘要（谁主动、聊了什么、邀约反馈）。
- 止损线：触发红灯条件时标记归档，不再出现在优先联系名单里。

## 弹出 A/B/C/D 实时进度表

每次运行固定先输出一张总览表：

| 代号 | 档案 | 目的 | 当前状态 | 红黄绿灯 | 上次谁主动 | 间隔天数 | 今天动作 |
| --- | --- | --- | --- | --- | --- | --- | --- |

表格下方只给三块短内容：
1. 今天优先发谁（最多 1 到 2 人）：读完对应 `people/<代号>.md` 后，每人给 1 条 10 到 20 字轻松短句或复约台阶，带回之前聊过的具体梗，绝不串台。
2. 今天先晾着谁：标明隔几天再看，防止单押上头。
3. 建议移出名单谁：凡是连续两次推脱无替代时间、超过 10 天单向冷场或明确拒绝的，标红灯并移入 `~/.hookup-skill/archive/`。

## 复约与固定轻松关系维护

- 见面体验好：隔 3 到 5 天用档案里记过的具体生活细节轻聊一次，对方回应热再给下次见面的台阶；不每天早晚安打卡轰炸。
- FWB / 固定轻松关系：保持频率稳定、预期一致、互不查岗；一旦某一方明显越界或想转关系，提示先做目的校准。

## 接手、交出、不交出

- 接手：多目标微信进度追踪、单人 `.md` 档案建立与增量维护、`weflow-cli` 只读拉取白名单聊天并刷新进度表、跨天维护频率、见面后复约与淘汰归档。
- 交出：A/B/C/D 进度总表、更新后的 `~/.hookup-skill/people/<代号>.md` 与 `~/.hookup-skill/dashboard.md`、当日优先动作与防串台短句。如果某人当下陷入冷淡上头需要急救，或准备进入现场见面转场，说明还需要急救或线下能力，可交回 `/hookup` 继续。
- 不交出：微信数据库解密脚本、自动代发群发脚本、未经用户点名扫描全部私人微信记录、记录对方手机号或住址等敏感隐私、把私密档案写进 git 仓库。
