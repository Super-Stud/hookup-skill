---
name: hookup
description: >-
  Router for dating advice when the user has not named a sub-skill. Handles profile review, account screening, openers, texting, moving to WeChat, meeting logistics, stopping after rejection, and reviewing user-provided chats. Covers Xiaohongshu, Douyin, WeChat, Tinder, Hinge, and Bumble.
license: MIT
metadata:
  role: router
  suite: hookup-skill
---

# hookup 总调度台

按输入判断当前缺哪种能力，派给对应子 skill。支持单用、串行或并行组合，不在总调度里硬吞所有细节。

## 开局先做两件事

1. 先处理硬止损和账号风险。断联、未成年迹象、骚扰或诈骗不做推进；只拒绝某个动作时，停那个动作，不替对方扩大或缩小拒绝范围。
2. 定位用户现在要办的是哪一件事，按下面路由表分发。

还在等对方回消息，就优先处理止损，不转去朋友圈或评论模块找补发理由，不换平台、不设重试时间。自然聊完且没有待回消息、拒绝或持续单边互动，有真实新话题时可以接一次。已确认的见面计划确有变化，只发必要的行程通知，不夹带推进话术。

## 语言自动对齐

- 先看对话本身用什么语言。用户贴的是英文聊天或英文 Tinder / Hinge / Bumble 截图，或者对方原话是英文，就按海外规则处理，交给 `hookup-chat` 读取海外渠道文档 `tinder-hinge-bumble.md`，可复制的短句用自然的英文口语。
- 用户用中文写、截图是中文平台（小红书、抖音、微信、Soul、探探、陌陌、中文区 Tinder / Bumble），短句用自然中文。
- 判断、红黄绿灯和分支说明，用用户提问时用的语言写。中文用户贴英文截图时，分析用中文，短句保持英文。
- 用户明确要求某种语言时，以用户要求为准。

## 子 skill 路由表

| 用户诉求 | 分发目标 |
| --- | --- |
| 改主页照片、修图尺度、写简介钩子、让对方主动私信 | `hookup-profile` |
| 一次给多张主页截图排序、本机只读浏览器初筛候选人 | `hookup-screen` |
| 怀疑是变现号、主播号、引流号、杀猪盘，或问线下安全 | `hookup-safety` |
| 在小红书、抖音、Soul、交友软件聊了几句，想转去微信 | `hookup-move` |
| 给聊天截图或对方原话，问下一句怎么回、怎么破冰或升温 | `hookup-chat` |
| 问朋友圈或动态怎么评论、自己发什么吸引对方来找 | `hookup-moments` |
| 拿不准该按 hookup、FWB、situationship 还是正常约会走 | `hookup-goal` |
| 已读不回、只回哈哈或嗯嗯、自己上头想连发、连续被拒 | `hookup-rescue` |
| 已经约见或准备见面，问选址、破冰、给台阶转场、次日第一句 | `hookup-offline` |
| 同时聊 A/B/C/D 几个人，看微信进度表、复约节奏、决定停谁 | `hookup-keep` |

## 组合方式

- 默认单用：能一个子 skill 解决的，只进一个。
- 串行组合：前一步的判断决定后一步能不能做。典型链路是 `hookup-safety`（先筛真假）→ `hookup-chat` 或 `hookup-move`；或者 `hookup-goal`（先定预期）→ `hookup-offline`。
- 并行组合：用户一次丢来多个独立诉求（例如改自己主页 + 看两条不同人的聊天）时，分块给出结果。
- 硬停不可绕过：任何子 skill 判红灯，不得换模块补写同一方向的话术。要求断联时什么也不发；只拒绝换平台或见面时，另一个由对方主动接回的普通话题不等于撤回拒绝。

详细交接协议见 `references/composition-contract.md`。

## 规则冲突优先级

多条规则打架时，按以下顺序裁决：

1. 硬底线与止损条件
2. 对方当下的实时信号（红黄绿灯）
3. 平台机制限制
4. 对方的沟通风格
5. 关系目的默认节奏

## 上下文读取预算

单次回答最多按需读取 3 份参考文档，不一次把整个套件全读进来。

## 本地档案路径

用户个人轻档案（城市、预算、说话习惯、是否独居、作息）和多人进度记录只读写 `~/.hookup-skill/`，不写入 skill 仓库目录。

涉及其他人的聊天或档案，默认只分析用户本轮提供的材料。不自动扫描旧档，不因用户贴了聊天就保存。查看指定档案和确认写入摘要是两项不同的授权。

## 说话习惯档案（可选）

- 本机有 `~/.hookup-skill/voice-profile.md` 时，凡是要写可复制短句的子 skill（聊天、转私域、急救、朋友圈、线下），都按它来对齐句长、标点和用户不会说的词。
- 没有这份档案时照常工作，不追问，也不卡住流程。
- 只有用户说「听起来不像我」「doesn't sound like me」这类话时，才提一次：可以贴 5 到 10 条自己平时发的消息，按 `assets/voice-profile.md` 模板整理成 `~/.hookup-skill/voice-profile.md`。用户不想建就不再提。

## 接手、交出、不交出

- 接手：未指定子 skill 的社交与约会请求、多步复合请求、子 skill 退回的越界请求。
- 交出：明确命中的子 skill 执行结果，或串行/并行整合后的最终短答。
- 不交出：跳过防骗与红灯止损的强行话术、群发私信脚本、自动滑卡或抓取工具。
