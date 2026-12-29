<p align="center">
  <strong>中文</strong> | <a href="./README_EN.md">English</a>
</p>

<p align="center">
  <h1>hookup-skill</h1>
</p>

<p align="center">
  <strong>别让 AI 替你写油腻小作文。一套懂平台、懂红黄绿灯、能直接复制发出的社交与约会 Agent Skills 套件，中文平台和海外 Tinder / Hinge / Bumble 都能用。</strong>
</p>

<p align="center">
  <sub>Practical adult dating, profile review, screening, texting, offline meetup, and multi-target pacing skills for Chinese platforms (Xiaohongshu, Douyin, Soul, WeChat) and for Tinder, Hinge, Bumble in English.</sub>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Skills-1%20Router%20%2B%2010%20Sub--Skills-111827?style=flat-square" alt="1+10 Skills"/>
  <img src="https://img.shields.io/badge/Claude_Code-Compatible-blueviolet?style=flat-square" alt="Claude Code"/>
  <img src="https://img.shields.io/badge/Codex-Compatible-10a37f?style=flat-square" alt="Codex"/>
  <img src="https://img.shields.io/badge/License-MIT-blue?style=flat-square" alt="MIT License"/>
</p>

<p align="center">
  <a href="#30-秒看懂它能干嘛">30 秒看懂</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#效果对比普通-ai-vs-hookup-skill">效果对比</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#1-分钟安装">安装</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#30-秒上手">上手示例</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#套件总表1--10">套件总表</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#可选接入-weflow-cli与隐私隔离">微信多目标档案</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#边界">边界</a>
</p>

---

## 30 秒看懂它能干嘛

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
git clone https://github.com/huangkezhen7-cloud/hookup-skill.git
cd hookup-skill
./scripts/install.sh --target all
```

只装到单个工具目录，或先空跑预览会安装到哪里：

```bash
./scripts/install.sh --target claude     # 安装到 ~/.claude/skills/
./scripts/install.sh --target codex      # 安装到 ~/.codex/skills/
./scripts/install.sh --target agents     # 安装到 ~/.agents/skills/
./scripts/install.sh --dry-run --target all
./scripts/install.sh --uninstall --target all
```

### 方式二：使用 `skills` CLI

```bash
npx skills add huangkezhen7-cloud/hookup-skill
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
| `hookup-safety` | 防骗与筛号。识别变现号、主播号、简介留微信号、机器人和杀猪盘，补齐线下见面安全清单与红线 |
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
├── README_EN.md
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
    │       ├── states/     state-machine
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

书籍只提炼可执行判断：Mark Manson *Models*、Aziz Ansari & Eric Klinenberg *Modern Romance*、Amir Levine & Rachel Heller *Attached*、Emily Nagoski *Come As You Are*、Dossie Easton & Janet Hardy *The Ethical Slut*、Tucker Max & Geoffrey Miller *Mate*、Robert Glover *No More Mr. Nice Guy*、Robert Greene *The Art of Seduction*。

---

## 边界

只面向成年人之间自愿的互动。对方明确拒绝、流露不适或持续沉默时立即停止。不提供骚扰、欺骗、自动群发私信、自动滑卡、爬虫或微信解密脚本。

## License

MIT
