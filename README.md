# hookup-skill

Practical adult dating, screening, texting, offline meeting, and multi-target pacing skills for Chinese platforms.

一套按「1 个总调度 + 10 个独立子 skill」组织的中文约会与社交实战套件，覆盖小红书、抖音、交友软件（Tinder、Bumble、Soul、探探、陌陌）和微信。

支持直接贴聊天截图、主页截图或文字。不依赖浏览器插件。

## 安装

一键安装全部 11 个 skill：

```bash
git clone https://github.com/huangkezhen7-cloud/hookup-skill.git
cd hookup-skill
./scripts/install.sh --target all
```

也可以只装到单个工具目录，或先空跑查看会装哪些目录：

```bash
./scripts/install.sh --target claude
./scripts/install.sh --target codex
./scripts/install.sh --target agents
./scripts/install.sh --dry-run --target all
./scripts/install.sh --uninstall --target all
```

如果使用 `skills` CLI：

```bash
npx skills add huangkezhen7-cloud/hookup-skill
```

## 套件总表（1 + 10）

不知道从哪一步开始时，直接调用 `/hookup`。明确要办哪一件事时，也可以直接点名子 skill。

| 入口 | 负责范围 |
| --- | --- |
| `hookup` | 总调度台。先看输入是什么，决定单用、串行还是并行调用子 skill，管规则冲突优先级和读取预算 |
| `hookup-profile` | 展示面体检与被动吸引。6 到 9 张低成本照片模板、线上抓人且线下不穿帮的修图线、主页简介钩子 |
| `hookup-screen` | 选人初筛。多张主页截图按真人把握、窗口和风格排序；可选本机只读浏览器初筛，发消息由人拍板 |
| `hookup-safety` | 防骗与筛号。识别变现号、主播号、简介留微信号、机器人和杀猪盘，补齐线下见面安全清单与红线 |
| `hookup-move` | 转私域。从抖音、小红书、Soul、Tinder 评论或私信自然转到微信，标明哪些情况不该要微信 |
| `hookup-chat` | 线上聊天核心。按「渠道、目的、状态、对方风格」四坐标组合读取参考文档，固定输出四段短答 |
| `hookup-moments` | 朋友圈与动态。怎么评对方动态不显殷勤、自己发什么能引对方来找你、控制互动频率 |
| `hookup-goal` | 目的校准。区分 hookup、FWB、situationship、dating 的节奏，提早发现双方预期不一致 |
| `hookup-rescue` | 急救与止损。处理已读不回、只回哈哈或嗯嗯、用户上头想连发、连续两次软拒绝后的强制停手 |
| `hookup-offline` | 线下见面与次日收尾。选址、头 30 分钟破冰、观察舒适度、给台阶自然转场、次日第一句与体面结束 |
| `hookup-keep` | 持续维护与复约。多目标 A/B/C/D 进度表、复约间隔与淘汰判断；可接入本机 `weflow-cli` 只读拉微信聊天 |

## 目录结构

```text
hookup-skill-v3/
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
    │   └── references/composition-contract.md
    ├── hookup-profile/SKILL.md
    ├── hookup-screen/SKILL.md
    ├── hookup-safety/SKILL.md
    ├── hookup-move/SKILL.md
    ├── hookup-chat/
    │   ├── SKILL.md
    │   └── references/
    │       ├── channels/   xiaohongshu, douyin, dating-apps, wechat
    │       ├── goals/      hookup, fwb, situationship, dating
    │       ├── states/     state-machine
    │       ├── personas/   communication-styles
    │       └── core/       examples-and-boundaries
    ├── hookup-moments/SKILL.md
    ├── hookup-goal/SKILL.md
    ├── hookup-rescue/SKILL.md
    ├── hookup-offline/SKILL.md
    └── hookup-keep/SKILL.md
```

## 可选接入 weflow-cli（仅用于 hookup-keep）

`hookup-keep` 本身不包含任何微信数据库解密代码。

如果你在 Mac 上安装了开源只读工具 [weflow-cli](https://github.com/zhuobichen/weflow-cli)，`hookup-keep` 会按你指定的联系人白名单调用 `weflow-cli sessions`、`weflow-cli messages` 或 `weflow-cli export-batch` 读取最近记录，刷新 A/B/C/D 进度表。

本机没有安装 `weflow-cli` 时，自动退回粘贴聊天文字、导入导出文件或贴截图模式。

所有个人五行档案和多人进度记录只保存在本机 `~/.hookup-skill/`，不写入仓库目录。

## 规则冲突优先级

多条规则同时命中时，按下面顺序裁决：

1. 硬底线与止损条件
2. 对方当下的实时信号（红黄绿灯）
3. 平台机制限制
4. 对方的沟通风格
5. 关系目的的默认节奏

## 致谢与参考

结构和判断模型参考了以下开源项目。本仓库所有文字均为原创重写，没有照搬原句：

- [qingsheng-skill](https://github.com/tomwong001/qingsheng-skill)
- [xiaohongshu-crush-analyzer](https://github.com/lhfer/xiaohongshu-crush-analyzer)
- [guanxi-skills](https://github.com/yubowen123/guanxi-skills)
- [conversation-playbook](https://github.com/kapamelia/conversation-playbook)
- [dating-master-skill](https://github.com/YixiaJack/dating-master-skill)
- [goutoujunshi](https://github.com/powerycy/goutoujunshi)
- [HowToGetAlongWithGirls](https://github.com/Mayuqi-crypto/HowToGetAlongWithGirls)
- tong-jincheng-skill（给台阶、自我炫耀容易变成反向信号、不靠冷落考验人性）

书籍只提炼可执行判断：

- Mark Manson, *Models*
- Aziz Ansari and Eric Klinenberg, *Modern Romance*
- Amir Levine and Rachel Heller, *Attached*
- Emily Nagoski, *Come As You Are*
- Dossie Easton and Janet Hardy, *The Ethical Slut*
- Tucker Max and Geoffrey Miller, *Mate*
- Robert Glover, *No More Mr. Nice Guy*
- Robert Greene, *The Art of Seduction*

## 边界

只面向成年人之间自愿的互动。对方明确拒绝、流露不适或持续沉默时立即停止。不提供骚扰、欺骗、自动群发私信、自动滑卡、爬虫或微信解密脚本。

## 评测

`evals/scenarios.md` 包含 18 个评测场景，覆盖总调度路由、筛号、四坐标聊天、止损急救、线下转场和多目标进度表。修改规则后可逐条重跑检查。

## License

MIT
