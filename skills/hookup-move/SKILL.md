---
name: hookup-move
description: >-
  Decide whether to suggest moving a mutual conversation from Xiaohongshu, Douyin, Soul, or a dating app to WeChat. Also covers phone numbers, iMessage, WhatsApp, and Instagram for Tinder, Hinge, and Bumble chats in English.
license: MIT
metadata:
  role: leaf
  suite: hookup-skill
---

# 转私域（转微信）

把公域或交友软件里已经聊热的对话自然带到微信，同时拦住过早要微信的翻车动作。

## 什么时候能转

必须同时满足三条，才给转微信话术：
1. 至少完成了 3 到 6 轮有效来回，对方有具体内容，不只回「哈哈」「嗯嗯」。
2. 对方已经表现出主动性（反问你、接你的梗、分享自己的日常）。
3. 账号已排除引流或变现嫌疑（对方主动秒丢微信号反而是高危信号）。

## 什么时候坚决不转

- 刚评论 1 条、刚匹配不到 3 句。
- 上一条没回，或对方已经说留在原平台：不补问、不先发自己的号。对方主动问起另一个普通话题，可以接那个话题，不重提换平台。
- 对方回复敷衍、间隔很长、明显在客套。
- 抖音或小红书主页自己挂着微信号（那是引流入口，不是私域窗口）。

## 分平台动作

- 小红书：先在低赞笔记评论区互动 1 到 2 轮，对方认真回了再转私信；私信聊热后再找自然理由换微信。
- 抖音：评论区接具体细节，对方回了再进私信；别在评论区直接要微信。
- Soul：在软件里聊到共同话题或准备定见面时间时再换微信，不刚匹配就要。
- Tinder / Bumble / 探探 / 陌陌：聊出节奏且准备敲定见面时间地点时换微信，理由最顺。

## 自然理由（给台阶，不硬要）

愿意就直接提一次，不编不常用软件或发不了地图的理由：「想接着跟你聊，要不要加微信？在这儿聊也行。」已有真实的便利理由，就接那个话题：
- 发照片或歌单：「刚拍了张路过那家店的图，加个微信发你」
- 敲定见面：「那周四晚上定那家，留个微信好找人」

## 海外 Tinder / Hinge / Bumble：换到号码、iMessage 或 Instagram

- 时机：App 里有来有回大约 5 到 12 条，对方会反问或接梗，再提换地方。
- 优先要号码。美国和加拿大多用 iMessage/短信，欧洲等地多用 WhatsApp。对方资料写了 Instagram 时也可以换 IG。
- 理由挂在约见面的具体事情上，比如定哪天喝一杯、发店的位置。不要说「let's move to WhatsApp/Telegram」，刚认识就提这两个软件很像诈骗开场。
- 可直接发：`easier to sort out a time over text. what's your number?` / `want to swap igs? easier to send you the place`
- 对方说先在 App 里聊，回 `all good, here's fine`，继续聊，不追问。
- 对方一匹配就主动要求跳到 WhatsApp、Telegram 或 Snapchat，先按 `hookup-safety` 的海外红灯核对。

## 说话习惯

- 本机有 `~/.hookup-skill/voice-profile.md` 时，给出转微信或换号码的短句前，先对齐用户的标点、句子长短和绝对不会说的词。

## 输出格式

1. 判定：现在能转 / 先再聊几轮 / 红灯别转。
2. 原因：一句说清卡在哪。
3. 话术：仅在「能转」时给 2 条 15 到 25 字真人短句；不能转时不给要微信话术，只给留在原平台的一句过渡。
4. 分支：对方明确同意才交换；说留在原平台就不再提；不回就不补，也不跨平台找人。只给建议，不替用户发送或添加。

## 接手、交出、不交出

- 接手：判断跨平台转微信的时机，提供符合平台机制的转私域短句和被婉拒时的体面回应。
- 交出：能否转的硬判定、具体转微信短句与分支应对。加上微信后的冷启动聊天或日常升温，说明还需要聊天能力，可交回 `/hookup` 继续。
- 不交出：刚认识硬要微信的模板、绕过平台防骚扰限制的技巧、向引流号导流。
