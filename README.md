<p align="center">
  <img src="assets/hookup-icon.jpg" width="140" height="140" alt="hookup-skill logo" />
</p>

<h1 align="center">hookup-skill</h1>

<p align="center">
  <strong>AI that actually helps you get laid instead of writing simp essays. 1+10 Agent Skills for Tinder, Hinge, Bumble, Xiaohongshu & WeChat.</strong>
</p>

<p align="center">
  <sub>约炮 skill：想约就直说。帮你看双方是不是一路人、怎么约、什么时候收手。</sub>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Skills-1%20Router%20%2B%2010%20Sub--Skills-111827?style=flat-square" alt="1+10 Skills"/>
  <img src="https://img.shields.io/badge/Works_With-Claude_%7C_Codex_%7C_Gemini_%7C_OpenCode_%7C_WorkBuddy_%7C_Grok-blueviolet?style=flat-square" alt="Compatible Clients"/>
  <img src="https://img.shields.io/badge/License-MIT-blue?style=flat-square" alt="MIT License"/>
</p>

<p align="center">
  <strong><a href="#english">English</a>&nbsp;&nbsp;·&nbsp;&nbsp;<a href="#中文">中文</a></strong>
</p>

---

<a id="english"></a>

# English

## The 30-second version

Ask a plain AI to reply to a match and you usually get one of four things: a three-line paragraph, "haha that's so cool!", a compliment that gives them nothing to answer, or advice to follow up after they've gone quiet.

`hookup-skill` is one router plus ten smaller skills. Paste a screenshot or the text of a chat and it tells you where things stand and gives you two or three short lines to send.

**Here for a hookup?** Say so in your prompt. When the match asks what you're looking for, say it plainly: `I'm looking for a hookup, not a relationship. What about you?` If you both want that and they're asking when to meet, suggest a time and public place. You don't need to move to another app or keep flirting first.

- **Tinder, Hinge, Bumble, done properly.** Hinge comments land on the specific prompt or photo. Bumble follows the current rules: since August 2026 either person can send the opening message, and the window is 72 hours. Tinder openers stay short and tied to a photo.
- **Chinese platforms too.** Xiaohongshu, Douyin, Soul, Tantan, Momo and WeChat each have their own rules.
- **Language follows the chat.** English chat or an English screenshot gets casual English lines. Chinese chat gets natural Chinese. The reasoning comes back in whatever language you asked in.
- **It knows when to stop.** Two soft rejections in a row, a clear no, or a profile that looks like a scam, and it tells you to stop instead of writing a comeback.
- **Small reads.** Each answer pulls at most three reference files, picked by app, goal, stage and the other person's style.
- **Your notes stay on your machine.** Per-person notes and the multi-person tracker live in `~/.hookup-skill/`, never in the repo.

```mermaid
flowchart LR
    A[Profile photos<br/>hookup-profile] --> B[Pick and screen<br/>hookup-screen / safety]
    B --> C[Move off the app<br/>hookup-move]
    C --> D[Texting<br/>hookup-chat / goal]
    D --> E[When it goes cold<br/>hookup-rescue]
    D --> F[First date and next day<br/>hookup-offline]
    F --> G[Keep track of several people<br/>hookup-keep]
```

On Chinese platforms "move off the app" means moving to WeChat. On Tinder, Hinge and Bumble it means a phone number, iMessage, Instagram or WhatsApp, usually tied to setting up a drink or coffee.

---

## Before and after

**Scene:** You matched on Bumble. She opened with "hey". You want to reply without sounding like everyone else.

| Plain AI | `hookup-skill` |
| --- | --- |
| "Hey! How's your day going? I saw your profile and you seem like such a vibe! I'd love to get to know you better. What are you up to this weekend? 😊" | **Read:** Yellow-green. She opened, but "hey" gives you nothing, so give her something easy to answer. Her third photo has a dog in it.<br>**Send one of these:**<br>1. `hey! your dog in pic 3 looks like he pays rent. what's his name`<br>2. `hey. serious question, is the dog the one who picked your photos`<br>**Skip:** "how are you", "what do you do", anything about how she looks.<br>**Watch for:** If she answers the dog question and adds something, keep going. If it's "haha" and nothing else twice, leave it. |

---

## Install in a minute

### Option 1: install all 11 skills with the script

```bash
git clone https://github.com/Super-Stud/hookup-skill.git
cd hookup-skill
./scripts/install.sh --target all
```

Install to one tool only, preview first, or remove:

```bash
./scripts/install.sh --target claude     # ~/.claude/skills/
./scripts/install.sh --target codex      # ~/.codex/skills/
./scripts/install.sh --target gemini     # ~/.gemini/skills/
./scripts/install.sh --target opencode   # ~/.config/opencode/skills/
./scripts/install.sh --target cursor     # ~/.cursor/skills/
./scripts/install.sh --target workbuddy  # ~/.workbuddy/skills/ (or --target codebuddy)
./scripts/install.sh --target openclaw   # ~/.openclaw/skills/
./scripts/install.sh --target agents     # ~/.agents/skills/ (shared AgentSkills path)
./scripts/install.sh --dry-run --target all
./scripts/install.sh --uninstall --target all
```

No CLI? **Grok Bot** supports `SKILL.md` natively, and in web chats (**Grok, Gemini, ChatGPT, DeepSeek, GLM, Kimi**), you can upload the `SKILL.md` you need plus its relevant `references/` file straight into your chat or project knowledge.

### Which Model Works Best?

Since `hookup-skill` uses the standard `SKILL.md` format, you can run it on any model via OpenCode, OpenClaw, Grok Bot, or web chats:

| Model | Best For | Note |
| --- | --- | --- |
| **Grok** | Flirting, banter, direct moves | Least preachy and loosest tone — rarely lectures you when things get flirty |
| **DeepSeek** | Chinese texting & humor | Natural Chinese internet slang, zero translation stiffness, very cheap |
| **GLM** | Budget Chinese daily texting | Smooth Chinese phrasing and low API cost via OpenCode / Claude Code |
| **Gemini** | Photo audits & long screenshots | Strong multi-image reading and long context for `hookup-profile` and `hookup-keep` |
| **Claude / Codex (GPT)** | Strict routing & multi-target CRM | Most disciplined on 4-coordinate rules and red/yellow/green brakes, though slightly more cautious on blunt hookup phrasing |

### Option 2: the `skills` CLI

```bash
npx skills add Super-Stud/hookup-skill
```

---

## Try it

Not sure which skill fits? Call the router, `/hookup` (or `$hookup` in Codex). If you know what you need, call the skill directly.

```text
# 1. Comment on a Hinge prompt
/hookup Here's her Hinge profile. Her prompt "Together we could" says "get lost in a city neither of us has been to." Give me 2 comments I could send with a like.

# 2. Pick photos for Tinder
/hookup-profile Here are 8 photos of me. Pick 6 for Tinder, put them in order, and tell me which ones to crop or drop.

# 3. She replied "haha" and nothing else
/hookup-rescue I asked if she wanted to grab a drink this week. Three hours later she just said "haha maybe". Reply or leave it?

# 4. Check a profile before messaging
/hookup-safety This Tinder match's bio says "not active here, add my IG". Real person or a funnel?
```

---

## The 1+10 suite

| Skill | What it handles |
| --- | --- |
| `hookup` | The router. Looks at what you sent, picks one skill or chains a few, and settles rule conflicts. If you have a voice profile at `~/.hookup-skill/voice-profile.md`, every drafted line follows it |
| `hookup-profile` | Your photos and bio. Picks and orders 6 to 9 photos, sets the retouching limit, writes bios people can reply to. Hinge prompts and voice prompts included. Before rewriting a bio it asks up to 3 questions to get your real details, and a full review ends with before/after scores from 1 to 10 and the top 3 fixes for today |
| `hookup-screen` | Ranks several profiles from screenshots by how likely they're real, whether they're active, and style fit |
| `hookup-safety` | Spots sales accounts, bots and romance scams, including OnlyFans, Snap and Telegram funnels and "move to WhatsApp" crypto pitches. First-date safety checklist |
| `hookup-move` | Moving off the app: to WeChat on Chinese platforms, or to a number, iMessage, Instagram or WhatsApp on Tinder, Hinge and Bumble. Also when not to ask yet |
| `hookup-chat` | The texting core. Routes by app, goal, stage and style, and returns a short read plus lines you can send. When you mention a country or city, it can also check a short guide to four cultural contexts |
| `hookup-moments` | WeChat Moments and social posts: how to comment without looking keen, and what to post so people message you |
| `hookup-goal` | Works out whether this is heading toward hookup, FWB, a situationship or dating, and flags when you two want different things |
| `hookup-rescue` | Ghosting, one-word replies, the urge to double text, and stopping after repeated soft rejections |
| `hookup-offline` | The date itself: where to go, the first 30 minutes, reading comfort, an easy next step, the next-day text, and a polite exit |
| `hookup-keep` | Tracking several people at once with an A/B/C/D board and a `.md` note per person. Can read WeChat history locally through `weflow-cli`. Ask "what's working for me?" and it reviews patterns across everyone you've talked to |

---

## Which rule wins

When rules disagree, the higher one wins:

1. **Hard limits and stop conditions** (a no, discomfort, two soft rejections)
2. **The other person's current signals** (green, yellow, red)
3. **App mechanics** (Bumble's 72-hour window, Hinge likes on a specific prompt, WeChat and Xiaohongshu message limits)
4. **Their communication style** (slow to warm up, dry, jokey, expressive)
5. **The default pace for the goal** (hookup, FWB, situationship, dating)

---

## Privacy and optional `weflow-cli`

`hookup-keep` contains **no WeChat database decryption code**.

- If you have the open-source read-only tool [weflow-cli](https://github.com/zhuobichen/weflow-cli) on your Mac, `hookup-keep` calls `weflow-cli sessions`, `weflow-cli messages` or `weflow-cli export-batch` for the contacts you list, then updates the A/B/C/D board and the per-person notes.
- Without `weflow-cli`, it falls back to pasted chats, exported files or screenshots.
- Per-person notes (`~/.hookup-skill/people/<name>.md`), the tracker (`~/.hookup-skill/dashboard.md`) and archived records stay in `~/.hookup-skill/` on your machine. So does your voice profile, `~/.hookup-skill/voice-profile.md`.

---

## Layout

```text
hookup-skill/
├── README.md
├── LICENSE
├── .gitignore
├── scripts/
│   └── install.sh
├── evals/
│   └── scenarios.md
└── skills/
    ├── hookup/
    │   ├── SKILL.md
    │   ├── assets/voice-profile.md
    │   └── references/composition-contract.md
    ├── hookup-profile/
    │   ├── SKILL.md
    │   └── references/exposure-playbook.md
    ├── hookup-screen/SKILL.md
    ├── hookup-safety/SKILL.md
    ├── hookup-move/SKILL.md
    ├── hookup-chat/
    │   ├── SKILL.md
    │   └── references/
    │       ├── channels/   xiaohongshu, douyin, dating-apps, wechat, tinder-hinge-bumble
    │       ├── goals/      hookup, fwb, situationship, dating
    │       ├── states/     state-machine, dirty-talk
    │       ├── personas/   communication-styles
    │       └── core/       examples-and-boundaries, culture-calibration
    ├── hookup-moments/SKILL.md
    ├── hookup-goal/SKILL.md
    ├── hookup-rescue/SKILL.md
    ├── hookup-offline/SKILL.md
    └── hookup-keep/
        ├── SKILL.md
        └── assets/person-profile.md
```

---

## Evals

`evals/scenarios.md` has 18 scenarios covering routing, screening, texting, stopping, first dates and tracking several people. Rerun them after changing any rules.

[Meeting-risk evals](evals/meeting-risk.md) add 30 original multi-turn comparisons (60 branches) for false alarms, missed warnings and warning timing. These are fictional test cases, not reported incidents.

Six more [source-informed comparisons](evals/meeting-risk-sourced.md) link to a [GitHub source index](evals/safety-sources.md) that distinguishes scam analyses, staged examples and synthetic research dialogues.

---

## Credits

The structure and some of the judgement calls draw on these open-source projects. All text here is written from scratch:

- [qingsheng-skill](https://github.com/tomwong001/qingsheng-skill)
- [xiaohongshu-crush-analyzer](https://github.com/lhfer/xiaohongshu-crush-analyzer)
- [guanxi-skills](https://github.com/yubowen123/guanxi-skills)
- [conversation-playbook](https://github.com/kapamelia/conversation-playbook)
- [dating-master-skill](https://github.com/YixiaJack/dating-master-skill)
- [goutoujunshi](https://github.com/powerycy/goutoujunshi)
- [HowToGetAlongWithGirls](https://github.com/Mayuqi-crypto/HowToGetAlongWithGirls)
- [claude-dating-skills](https://github.com/joshpocock/claude-dating-skills) (the voice profile, before/after profile scores, and reviewing patterns across matches)
- [hinge-profile-optimizer](https://github.com/b1rdmania/hinge-profile-optimizer) (asking questions first so profile copy comes from real details)
- [evidence-based-dating](https://github.com/lucasbaret/evidence-based-dating) (it notes that US and European data may not carry over elsewhere, which led to the four-context calibration)
- `tong-jincheng-skill` (giving the other person an easy out, why showing off backfires, not testing people by going cold)

Safety design references on GitHub: [HowToAvoidScams](https://github.com/QERSSD/HowToAvoidScams) (scenario coverage and urgency), [Scammer.skill](https://github.com/naxiaoduo/Scammer.skill) (stage-aware advice), [automatic-romancescam-digger](https://github.com/gsuareztangil/automatic-romancescam-digger) (separating evidence types), and [love-lies](https://github.com/Offensive-AI-Lab/love-lies) (multi-turn evaluation). No third-party code, datasets or case text are bundled for this workflow.

Books, used only for practical judgement: Mark Manson, *Models*; Aziz Ansari and Eric Klinenberg, *Modern Romance*; Amir Levine and Rachel Heller, *Attached*; Emily Nagoski, *Come As You Are*; Dossie Easton and Janet Hardy, *The Ethical Slut*; Tucker Max and Geoffrey Miller, *Mate*; Robert Glover, *No More Mr. Nice Guy*; Robert Greene, *The Art of Seduction*.

---

## Boundaries

For consenting adults only. Stop when the other person says no, seems uncomfortable, or keeps going quiet. No harassment, deception, mass DMs, auto-swiping, scraping, or WeChat decryption scripts.

## License

MIT

---

<a id="中文"></a>

# 中文

## 30 秒看懂它能干嘛

**只约不谈，直接说。** 贴聊天截图，告诉 `/hookup`「我只想约，不找对象」。对方问你找什么，就照实说。对方说「可以先见见，但别想太多」，那就只约一杯，不替对方答应别的。只回「哈哈」不算接了邀约；主动给了时间，就接着定地点。

普通 AI 帮你回消息，最容易翻车的是四件事：动辄写三行小作文、满嘴“哈哈真巧”、分不清对方是礼貌敷衍还是有窗口、明明对方已读不回还教你继续追问。

`hookup-skill` 按「**1 个总调度 + 10 个独立子 skill**」拆解，覆盖小红书、抖音、交友软件（Tinder / Bumble / Soul / 探探 / 陌陌）和微信全链路，英文的 Tinder / Hinge / Bumble 另有一套按海外机制写的规则：

- **直接贴截图或文字就能用**：主页截图、聊天截图、6 到 9 张待选照片都可以，不依赖浏览器插件。
- **四坐标精准路由**：每次只按「渠道 × 目的 × 状态 × 对方风格」按需读取不超过 3 篇参考文档，不把上下文灌成大杂烩。
- **强制红黄绿灯刹车**：明确什么时候该推、什么时候只发一句短句、连续两次软拒绝立刻停手。
- **固定四段短答**：每次只输出「局势判断 / 2–3 条可直接复制的短句 / 避雷点 / 下一步观察信号」，没有废话。
- **语言自动对齐**：中文对话出中文短句；英文对话或英文 Tinder / Hinge / Bumble 截图出自然英文短句，分析仍用你提问的语言。
- **本机个人档案隔离**：多目标跟进表和每个人的 `.md` 档案只保存在 `~/.hookup-skill/`，绝不写进仓库。

```mermaid
flowchart LR
    A[展示面选图<br/>hookup-profile] --> B[选人与防骗<br/>hookup-screen / safety]
    B --> C[转微信私域<br/>hookup-move]
    C --> D[四坐标聊天 & 朋友圈<br/>hookup-chat / moments / goal]
    C -. 海外 .-> H[换号码 / IG / WhatsApp<br/>约一杯酒或咖啡]
    H -.-> D
    D --> E[急救止损<br/>hookup-rescue]
    D --> F[线下见面与次日收尾<br/>hookup-offline]
    F --> G[多目标进度与个人档案<br/>hookup-keep]
```

---

## 效果对比：普通 AI vs `hookup-skill`

**场景**：小红书刷到一个 12 赞的手冲咖啡贴，刚认识，想自然搭话（偏轻松短线，但不想显得油腻或一上来要微信）。

| 普通 AI 常见回复 | `hookup-skill` 实测输出（`hookup` → `hookup-chat`） |
| --- | --- |
| “哇塞！你拍的手冲咖啡好有氛围感呀！我也超级喜欢喝手冲，感觉你是个很有生活品味的人～不知道方不方便交个朋友加个微信，以后可以一起探店呀哈哈！” | **局势判断**：黄灯。小红书冷启动第一句不要提微信、不要直接约、不要连发评论加私信。<br>**可直接发的短句**：<br>1. `这支豆子看着烘焙度挺浅的，喝起来偏果酸吗`（稳妥）<br>2. `杯子配这光挺好看，你自己冲还是店里拍的`（轻松）<br>**避雷**：别夸“很有品味”，别第一句就问探店或要微信。<br>**观察信号**：对方只回“是呀/还好”就不追；如果主动聊豆子或店名，再接第二句。 |

---

## 1 分钟安装

### 方式一：脚本一键安装全部 11 个 skill（推荐）

```bash
git clone https://github.com/Super-Stud/hookup-skill.git
cd hookup-skill
./scripts/install.sh --target all
```

只装到单个工具目录，或先空跑预览会安装到哪里：

```bash
./scripts/install.sh --target claude     # ~/.claude/skills/
./scripts/install.sh --target codex      # ~/.codex/skills/
./scripts/install.sh --target gemini     # ~/.gemini/skills/
./scripts/install.sh --target opencode   # ~/.config/opencode/skills/
./scripts/install.sh --target cursor     # ~/.cursor/skills/
./scripts/install.sh --target workbuddy  # ~/.workbuddy/skills/（CLI 可用 --target codebuddy）
./scripts/install.sh --target openclaw   # ~/.openclaw/skills/
./scripts/install.sh --target agents     # ~/.agents/skills/（通用 AgentSkills 目录）
./scripts/install.sh --dry-run --target all
./scripts/install.sh --uninstall --target all
```

不用命令行也能用：**Grok Bot** 原生支持 `SKILL.md`；在网页版 **Grok、Gemini、ChatGPT、DeepSeek、GLM（智谱）、Kimi、豆包** 中，直接把对应子 skill 的 `SKILL.md` 和参考文档传进对话或项目知识库就行。

### 底层模型怎么选

这套标准 `SKILL.md` 在 OpenCode、OpenClaw、Grok Bot 或网页端都能自由切换模型：

| 模型 | 最擅长的场景 | 实战评价 |
| --- | --- | --- |
| **Grok** | 暧昧推拉、直球推进、接梗 | 尺度最松、最不爱说教，不容易动不动给你上思想品德课 |
| **DeepSeek** | 中文聊天、小红书/微信网感 | 中文口语和玩梗非常自然、几乎零翻译腔，价格便宜 |
| **GLM（智谱）** | 预算敏感的日常中文短句与整理 | 国内通过 OpenCode / Claude Code 接 API 方便又省钱 |
| **Gemini** | 批量看图选照片、长聊天截图复盘 | 多图理解和长上下文很稳，跑 `hookup-profile` 和 `hookup-keep` 最划算 |
| **Claude / Codex（GPT）** | 严格按四坐标读文档、管多目标档案 | 规则执行最稳、控红黄绿灯准，但在极直白的约炮措辞上偶尔偏保守 |

### 方式二：使用 `skills` CLI

```bash
npx skills add Super-Stud/hookup-skill
```

---

## 30 秒上手

不知道该点哪个子 skill 时，直接叫总调度 `/hookup`（在 Codex 里用 `$hookup`）；明确要办哪件事时，也可以直接点名子 skill：

```text
# 1. 刚刷到小红书/抖音主页，贴截图写第一句
/hookup 这是她的小红书主页截图，刚刷到，目标轻松认识，帮我看真人把握并给 2 句自然开场。

# 2. 从 8 张自拍里挑 6 张做交友软件主页
/hookup-profile 这 8 张照片帮我挑 6 张、排好顺序，顺便告诉我哪张需要裁切、哪张容易显得刻意。

# 3. 对方微信只回“哈哈”或已读不回，防止自己上头连发
/hookup-rescue 我刚发了“周末有空吗”，她隔了 3 小时只回“哈哈最近好忙”，我该怎么接还是先放着？

# 4. 刷新微信里 A / B / C 的进度表和个人档案
/hookup-keep 帮我更新一下最近跟 A、B、C 的聊天进度，把新聊到的喜好和雷区补进她们各自的档案。
```

---

## 套件总表（1 + 10）

| 入口 | 负责范围 |
| --- | --- |
| `hookup` | 总调度台。先看输入是什么，决定单用、串行还是并行调用子 skill，管规则冲突优先级和读取预算；本机有说话习惯档案 `~/.hookup-skill/voice-profile.md` 时，写短句的子 skill 都按它来 |
| `hookup-profile` | 展示面体检与被动吸引。6–9 张照片批量排序与裁切建议、线上抓人且线下不穿帮的修图线、简介钩子；改简介前最多反问 3 个问题挖真实素材，完整体检给改前 / 改后 1–10 分和今天最优先改的 3 件事 |
| `hookup-screen` | 选人初筛。多张主页截图按真人把握、窗口和风格排序；可选本机只读浏览器初筛，发消息由人拍板 |
| `hookup-safety` | 防骗、付款和线下安全。分开看主页、聊天和现场证据；判断要不要停消费、转账或赴约，不给人贴身份标签 |
| `hookup-move` | 转私域。从抖音、小红书、Soul、Tinder 评论或私信自然转到微信，标明哪些情况不该要微信 |
| `hookup-chat` | 线上聊天核心。四坐标路由，含顺杆接梗、观察式冷读、轻推拉、微承诺阶梯、5–8 秒短语音时机与 27+ 组中式正反话术；用户提到国家或城市时，按需读四个语境圈的轻量校准 |
| `hookup-moments` | 朋友圈与动态。怎么评对方动态不显殷勤、自己发什么能引对方来找你、控制互动频率 |
| `hookup-goal` | 目的校准。区分 hookup、FWB、situationship、dating 的节奏，提早发现双方预期不一致 |
| `hookup-rescue` | 急救与止损。处理已读不回、只回哈哈或嗯嗯、上头想连发、连续两次软拒绝后的强制红灯停手 |
| `hookup-offline` | 线下见面与次日收尾。选址、头 30 分钟破冰、观察舒适度、给台阶自然转场、次日第一句与体面结束 |
| `hookup-keep` | 持续维护与复约。多目标 A/B/C/D 进度表、每人一份个人 `.md` 档案、复约间隔与淘汰判断；可选接 `weflow-cli` 只读拉微信聊天；问「我最近哪招最管用」时做跨对象复盘 |

---

## 规则冲突优先级

多条规则同时命中时，按下面顺序裁决（高优先级无条件压过低优先级）：

1. **硬底线与止损条件**（拒绝、不适、两次软拒绝立刻停）
2. **对方当下的实时信号**（红 / 黄 / 绿灯）
3. **平台机制限制**（防限流、防吞私信、防封号）
4. **对方的沟通风格**（慢热 / 高冷 / 爱玩梗 / 情绪外放）
5. **关系目的的默认节奏**（hookup / FWB / situationship / dating）

---

## 可选接入 `weflow-cli` 与隐私隔离

`hookup-keep` 本身**不包含任何微信数据库解密代码**。

- 如果你在 Mac 上安装了开源只读工具 [weflow-cli](https://github.com/zhuobichen/weflow-cli)，`hookup-keep` 会按你指定的联系人白名单调用 `weflow-cli sessions`、`weflow-cli messages` 或 `weflow-cli export-batch` 读取最近记录，自动刷新 A/B/C/D 进度表并更新个人档案。
- 本机没有安装 `weflow-cli` 时，自动退回粘贴聊天文字、导入导出文件或贴截图模式。
- 所有个人档案（`~/.hookup-skill/people/<name>.md`）、多目标进度表（`~/.hookup-skill/dashboard.md`）和归档记录只保存在本机 `~/.hookup-skill/`，不写入仓库目录。说话习惯档案 `~/.hookup-skill/voice-profile.md` 也一样，只存在本机。

---

## 目录结构

```text
hookup-skill/
├── README.md
├── LICENSE
├── .gitignore
├── scripts/
│   └── install.sh
├── evals/
│   └── scenarios.md
└── skills/
    ├── hookup/
    │   ├── SKILL.md
    │   ├── assets/voice-profile.md
    │   └── references/composition-contract.md
    ├── hookup-profile/
    │   ├── SKILL.md
    │   └── references/exposure-playbook.md
    ├── hookup-screen/SKILL.md
    ├── hookup-safety/SKILL.md
    ├── hookup-move/SKILL.md
    ├── hookup-chat/
    │   ├── SKILL.md
    │   └── references/
    │       ├── channels/   xiaohongshu, douyin, dating-apps, wechat, tinder-hinge-bumble
    │       ├── goals/      hookup, fwb, situationship, dating
    │       ├── states/     state-machine, dirty-talk
    │       ├── personas/   communication-styles
    │       └── core/       examples-and-boundaries, culture-calibration
    ├── hookup-moments/SKILL.md
    ├── hookup-goal/SKILL.md
    ├── hookup-rescue/SKILL.md
    ├── hookup-offline/SKILL.md
    └── hookup-keep/
        ├── SKILL.md
        └── assets/person-profile.md
```

---

## 评测

`evals/scenarios.md` 包含 18 个评测场景，覆盖总调度路由、筛号、四坐标聊天、止损急救、线下转场和多目标进度表。修改规则后可逐条重跑检查。

[约见防骗评测](evals/meeting-risk.md)另有 30 组原创多轮对照（60 条分支），同时检查误报、漏报和提醒是否及时。素材为虚构测试，不是报案数据。

另外有 [6 组带出处的原创对照](evals/meeting-risk-sourced.md)，从 [GitHub 来源索引](evals/safety-sources.md)可逐条回查套路分析、阶段示例和合成研究材料。

---

## 致谢与参考

结构和判断模型参考了以下开源项目，本仓库所有文字均为原创重写：

- [qingsheng-skill](https://github.com/tomwong001/qingsheng-skill)
- [xiaohongshu-crush-analyzer](https://github.com/lhfer/xiaohongshu-crush-analyzer)
- [guanxi-skills](https://github.com/yubowen123/guanxi-skills)
- [conversation-playbook](https://github.com/kapamelia/conversation-playbook)
- [dating-master-skill](https://github.com/YixiaJack/dating-master-skill)
- [goutoujunshi](https://github.com/powerycy/goutoujunshi)
- [HowToGetAlongWithGirls](https://github.com/Mayuqi-crypto/HowToGetAlongWithGirls)
- [claude-dating-skills](https://github.com/joshpocock/claude-dating-skills)（说话习惯档案、主页改前改后打分、跨对象复盘的思路）
- [hinge-profile-optimizer](https://github.com/b1rdmania/hinge-profile-optimizer)（改主页前先反问、挖用户自己的真实素材）
- [evidence-based-dating](https://github.com/lucasbaret/evidence-based-dating)（它指出欧美数据换地区不一定通用，四个语境圈的校准由此补上）
- `tong-jincheng-skill`（给台阶、自我炫耀容易变成反向信号、不靠冷落考验人性）

防骗模块参考的 GitHub 项目：[HowToAvoidScams](https://github.com/QERSSD/HowToAvoidScams)（场景和应急分流）、[Scammer.skill](https://github.com/naxiaoduo/Scammer.skill)（按阶段给动作）、[automatic-romancescam-digger](https://github.com/gsuareztangil/automatic-romancescam-digger)（分开看证据来源）、[love-lies](https://github.com/Offensive-AI-Lab/love-lies)（多轮评测）。没有引入这些项目的代码、数据或案例原文。

书籍只提炼可执行判断：Mark Manson *Models*、Aziz Ansari & Eric Klinenberg *Modern Romance*、Amir Levine & Rachel Heller *Attached*、Emily Nagoski *Come As You Are*、Dossie Easton & Janet Hardy *The Ethical Slut*、Tucker Max & Geoffrey Miller *Mate*、Robert Glover *No More Mr. Nice Guy*、Robert Greene *The Art of Seduction*。

---

## 边界

只面向成年人之间自愿的互动。对方明确拒绝、流露不适或持续沉默时立即停止。不提供骚扰、欺骗、自动群发私信、自动滑卡、爬虫或微信解密脚本。

## License

MIT
