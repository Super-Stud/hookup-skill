<p align="center">
  <a href="./README.md">中文</a> | <strong>English</strong>
</p>

<p align="center">
  <h1>hookup-skill</h1>
</p>

<p align="center">
  <strong>Stop letting AI write your texts like a cover letter. Dating and texting skills that know the app, read the signals, and hand you lines you can actually send.</strong>
</p>

<p align="center">
  <sub>For Tinder, Hinge and Bumble in English, and for Chinese platforms: Xiaohongshu, Douyin, Soul and WeChat.</sub>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Skills-1%20Router%20%2B%2010%20Sub--Skills-111827?style=flat-square" alt="1+10 Skills"/>
  <img src="https://img.shields.io/badge/Claude_Code-Compatible-blueviolet?style=flat-square" alt="Claude Code"/>
  <img src="https://img.shields.io/badge/Codex-Compatible-10a37f?style=flat-square" alt="Codex"/>
  <img src="https://img.shields.io/badge/License-MIT-blue?style=flat-square" alt="MIT License"/>
</p>

<p align="center">
  <a href="#the-30-second-version">Overview</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#before-and-after">Before / after</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#install-in-a-minute">Install</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#try-it">Try it</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#the-110-suite">Suite</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#privacy-and-optional-weflow-cli">Privacy</a>&nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="#boundaries">Boundaries</a>
</p>

---

## The 30-second version

Ask a plain AI to reply to a match and you usually get one of four things: a three-line paragraph, "haha that's so cool!", a compliment that gives them nothing to answer, or advice to follow up after they've gone quiet.

`hookup-skill` is one router plus ten smaller skills. Paste a screenshot or the text of a chat and it tells you where things stand and gives you two or three short lines to send.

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
git clone https://github.com/huangkezhen7-cloud/hookup-skill.git
cd hookup-skill
./scripts/install.sh --target all
```

Install to one tool only, preview first, or remove:

```bash
./scripts/install.sh --target claude     # ~/.claude/skills/
./scripts/install.sh --target codex      # ~/.codex/skills/
./scripts/install.sh --target agents     # ~/.agents/skills/
./scripts/install.sh --dry-run --target all
./scripts/install.sh --uninstall --target all
```

### Option 2: the `skills` CLI

```bash
npx skills add huangkezhen7-cloud/hookup-skill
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

## Evals

`evals/scenarios.md` has 18 scenarios covering routing, screening, texting, stopping, first dates and tracking several people. Rerun them after changing any rules.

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

Books, used only for practical judgement: Mark Manson, *Models*; Aziz Ansari and Eric Klinenberg, *Modern Romance*; Amir Levine and Rachel Heller, *Attached*; Emily Nagoski, *Come As You Are*; Dossie Easton and Janet Hardy, *The Ethical Slut*; Tucker Max and Geoffrey Miller, *Mate*; Robert Glover, *No More Mr. Nice Guy*; Robert Greene, *The Art of Seduction*.

---

## Boundaries

For consenting adults only. Stop when the other person says no, seems uncomfortable, or keeps going quiet. No harassment, deception, mass DMs, auto-swiping, scraping, or WeChat decryption scripts.

## License

MIT
