---
name: hookup-chat
description: >-
  Help with a chat screenshot or message, a first opener, mutual banter, or a low-pressure meetup. Uses channel, goal, stage, and communication style. Covers Xiaohongshu, Douyin, WeChat, and English Tinder, Hinge, and Bumble chats.
license: MIT
metadata:
  role: leaf
  suite: hookup-skill
---

# 线上聊天核心

负责把一张聊天截图、主页截图或几句原话，变成当下最稳的一条真人短句。不依赖任何浏览器插件。

## 开局定位四个坐标

收到输入后，先在首行标出四个坐标；用户没写明时直接按上下文推断并标出：

- 渠道：`小红书` / `抖音` / `交友软件` / `微信` / `海外交友软件`（英文 Tinder / Hinge / Bumble）
- 目的：`hookup` / `FWB` / `situationship` / `dating` / `未定`。明确要约炮就选 `hookup`；目的不清楚时不替任一方选短期关系。
- 当前状态：`刚认识` / `升温` / `调情` / `给台阶邀约` / `见面与后续` / `冷场或止损`
- 对方风格：`御姐` / `甜妹` / `慢热文艺` / `直球快节奏`

## 按需读取参考文档（单次最多 3 份）

不要一次读完 `references/` 下所有文件。按命中的坐标最多挑 3 份读：

- 渠道：`references/channels/xiaohongshu.md`、`douyin.md`、`dating-apps.md`（中文区交友软件，含 Soul、探探、陌陌、中文区 Tinder / Bumble）、`wechat.md`、`tinder-hinge-bumble.md`（英文 Tinder / Hinge / Bumble）
- 目的：`references/goals/hookup.md`、`fwb.md`、`situationship.md`、`dating.md`
- 状态：`references/states/state-machine.md`
- 聊骚（可选）：`references/states/dirty-talk.md`。只在私聊已经到调情，并且对方接住了玩笑、自己加码或先开了带颜色的玩笑时读，同样算进最多 3 份的预算。刚认识、公开评论、对方没接住或拒绝时不读。
- 风格：`references/personas/communication-styles.md`
- 短句锚点与硬底线：`references/core/examples-and-boundaries.md`
- 跨文化校准（可选）：`references/core/culture-calibration.md`。只在用户提到国家或城市、或截图明显是跨文化场景时读，同样算进最多 3 份的预算。对方当下的实时信号永远压过里面的地区默认值。

明确走 `hookup` 且要谈预期或见面时，优先保留渠道和 hookup 目的参考。对方明确愿意见面，就只安排见面，不为凑阶段硬撩或转微信，也不把愿意见当成同意后续。

## 语言自动对齐

- 对方的消息或截图是英文，或者是英文界面的 Tinder / Hinge / Bumble：渠道坐标标 `海外交友软件`，读 `references/channels/tinder-hinge-bumble.md`，可复制短句用自然英文口语，长度不套 10 到 25 字的中文限制，一条只放一个点。
- 中文平台或中文对话：短句用自然中文。
- 判断和分支说明用用户提问的语言。中文用户贴英文截图时，分析写中文，短句保持英文原文。

## 规则冲突优先级

四个坐标互相打架时，按下面顺序裁决，不可倒置：

1. 硬底线与止损条件（明确拒绝、两次推脱无替代时间、已出现具体风险行为）。只有模糊主页线索不判诈骗；付款和见面风险交回 `/hookup` 走安全判断。
2. 对方当下的实时信号（红黄绿灯）
3. 渠道机制限制（例如小红书未互关私信条数、Soul 无真人头像）
4. 对方的沟通风格
5. 关系目的的默认节奏

直接调用本 skill 时也一样：有未成年迹象不写定向搭讪或调情；明确拒绝或不适就停相应方向，要求断联则不发。上一条还没回就不补消息、不换渠道、不定时重试。自然聊完且没有这些信号时，有具体新话题才可开一次。

## 固定四步输出

1. 判断：账号可见线索（有才说）、四个坐标、当前卡点，压在 2 到 3 句内。
2. 红黄绿灯：结论只管用户问的动作（发 / 等 / 停）。转微信被拒，不影响对方主动另开的普通话题，但不能借话题重新提微信。红灯时不给该方向的挽回或开场话术。
3. 真人短句：仅在绿灯或可控黄灯下给 2 到 3 条不同风格的可直接复制短句，每条 10 到 25 字，口语自然，禁止油腻土味、查户口、自我炫耀和长篇小作文。
4. 分支应对：能发时写对方热情、平淡或不回的下一步。不回就不补；当前已该停就不设计重启。

## 个人轻档案约束

如果本机存在 `~/.hookup-skill/self-profile.md`（城市、预算、说话习惯、是否独居、作息），生成邀约和语气时按它收口；没有时按普通预算和克制口语处理。

- 本机有 `~/.hookup-skill/voice-profile.md` 时，输出可复制短句前先对齐用户的标点、句子长短和绝对不会说的词。

## 接手、交出、不交出

- 接手：单人线上对话破冰、日常接话、升温拉扯、轻度调情、双方接住之后的聊骚与试探邀约。
- 交出：四步精简答复和可直接发送的短句。如果发现明显诈骗特征、陷入持续冷淡上头、需要规划线下转场或同步管多人进度，说明还需要防骗、急救、线下或持续维护能力，可交回 `/hookup` 继续。
- 不交出：给红灯账号硬写开场白、群发模板、突破明确拒绝的死缠烂打话术。
