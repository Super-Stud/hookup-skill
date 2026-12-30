<p align="center">
  <img src="assets/hookup-icon.jpg" width="140" height="140" alt="hookup-skill logo" />
</p>

<h1 align="center">约炮skill / hookup-skill</h1>

<p align="center">
  <strong>Short, screenshot-first advice for consenting adults. Know what to send and when to stop.</strong>
</p>

<p align="center">
  <sub>贴截图或原话，先看该不该发。能发就说人话，该停就不凑话术。</sub>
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

| 对方怎么回 | 下一步 |
| --- | --- |
| 「最近忙」 | 收住这次邀约。不补一句「那下周呢」。 |
| 「周五忙，周日行」 | 接周日，定时间和地点。 |

```bash
npx skills add Super-Stud/hookup-skill
```

装好试一句：`$hookup 对方回「最近忙」，我还要再约吗？`（其他客户端可用 `/hookup`。）

<a id="english"></a>

# English

## The 30-second version

Ask a plain AI to reply to a match and you usually get one of four things: a three-line paragraph, "haha that's so cool!", a compliment that gives them nothing to answer, or advice to follow up after they've gone quiet.

`hookup-skill` is one router plus ten smaller skills. Paste a screenshot or the text of a chat and it tells you where things stand and gives you two or three short lines to send.

**Here for a hookup?** Say so in your prompt. When the match asks what you're looking for, say it plainly: `I'm looking for a hookup, not a relationship. What about you?` If you both want that and they're asking when to meet, suggest a time and public place. You don't need to move to another app or keep flirting first.

- **Tinder, Hinge and Bumble.** Use a specific prompt, photo or profile detail and follow the messaging controls you see in the app.
- **Chinese platforms too.** Xiaohongshu, Douyin, Soul, Tantan, Momo and WeChat each have their own rules.
- **Language follows the chat.** English chat or an English screenshot gets casual English lines. Chinese chat gets natural Chinese. The reasoning comes back in whatever language you asked in.
- **It knows when to stop.** A clear no, repeated declined invitations, or a concrete risk like being asked to send money before meeting calls for a stop, not a comeback.
- **Small reads.** Each answer pulls at most three reference files, picked by app, goal, stage and the other person's style.
- **No chat notes by default.** Optional, approved notes stay outside the repo in `~/.hookup-skill/`. Chat input may still be processed by your model provider.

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
./scripts/install.sh --target codex      # ~/.agents/skills/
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

The script skips existing paths. Uninstall only removes links to this checkout and copies marked by this installer. Old unmarked copies or links to another checkout are left alone. The default symlinks follow checkout updates; to refresh a managed `--copy` snapshot, review it, uninstall, then copy again.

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
| `hookup-keep` | Reviews the conversations you provide; creates anonymized notes only with approval |

---

## Which rule wins

When rules disagree, the higher one wins:

1. **Hard limits and stop conditions** (a no, discomfort, two soft rejections)
2. **The other person's current signals** (green, yellow, red)
3. **App mechanics** (use the message controls and limits you actually see)
4. **Their communication style** (slow to warm up, dry, jokey, expressive)
5. **The default pace for the goal** (hookup, FWB, situationship, dating)

---

## Privacy and local notes

Paste a redacted excerpt or select the export you want to share. The skill does not access the WeChat database. Reviewing is not permission to save: by default, the result stays in the reply. If you ask to save, review the anonymized summary and path before it writes to `~/.hookup-skill/`. Keeping a file locally does not make model processing local.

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

[Behavior scenarios](evals/scenarios.md) cover routing, screening, texting, first dates, stopping and privacy. Use the same inputs through the router and the relevant leaf skills. CI checks installation and skill metadata on pull requests; it does not run model evaluations.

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
- **默认不建档**：只分析你给的内容。明确确认保存后，匿名摘要才写进 `~/.hookup-skill/`，不写进仓库。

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

| 普通 AI 风格示例 | `hookup-skill` 输出示例（`hookup` → `hookup-chat`） |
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
./scripts/install.sh --target codex      # ~/.agents/skills/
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

脚本会跳过已有同名路径。卸载只移除指向当前 checkout 的链接，或本安装器标记过的副本；旧版未标记的副本和其他 checkout 的链接都保留。软链接随 checkout 更新；要更新 `--copy` 安装，先检查是否有本地改动，再卸载并重装。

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

# 4. 对照几段聊天，只出进度表
/hookup-keep 这是 A、B、C 最近的聊天摘要，帮我看哪段该接、哪段该停，先不保存。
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
| `hookup-keep` | 对照用户提供的几段聊天，按 A/B/C/D 给进度表和下一步；匿名档案默认关闭 |

---

## 规则冲突优先级

多条规则同时命中时，按下面顺序裁决（高优先级无条件压过低优先级）：

1. **硬底线与止损条件**（拒绝、不适、两次软拒绝立刻停）
2. **对方当下的实时信号**（红 / 黄 / 绿灯）
3. **平台机制限制**（防限流、防吞私信、防封号）
4. **对方的沟通风格**（慢热 / 高冷 / 爱玩梗 / 情绪外放）
5. **关系目的的默认节奏**（hookup / FWB / situationship / dating）

---

## 聊天隐私与存档

`hookup-keep` 只看你贴的文字、截图，或你明确选中的导出文件，不接入微信聊天库。默认只在回复里给表，不建档。要留档，先确认匿名摘要和文件路径，再写到 `~/.hookup-skill/`；不存聊天原文、截图和可识别信息。文件在本机不代表模型在本机，发材料前请先裁剪、打码。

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

[行为用例](evals/scenarios.md) 可以同题分别跑总入口和子 Skill。CI 跑安装冲突、卸载归属和元数据校验，不把静态检查当作模型表现。也可本地运行 `bash tests/install.sh` 和 `ruby tests/validate-skills.rb`。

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
