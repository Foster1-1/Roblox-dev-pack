# 13 · Compliance

Roblox enforces most youth-protection law at the platform level (age checks, chat rules, parental controls). Your job is not to build anything that works against it. This chapter is a working summary, **not legal advice**. If money or a takedown is at stake, read the source.

## Roblox rules (enforced on your game)

| Rule | What it requires | What to build | Status |
|---|---|---|---|
| **Reward-driven media feeds** (since 25 Aug 2026) | No Kids & Select eligibility for a game that combines a media feed + autoplay/loop/infinite scroll/autoscroll + a reward (or implied reward) for continued watching. Official rewarded video ads are exempt | Never tie stats, speed, currency or progress to watching or scrolling a feed. Use interactive gameplay and opt-in rewarded video only | [VERIFIED 2026-12-17] [D21] |
| **Paid random items** | Odds shown and totaling 100%; `PolicyService` restrictions honored; pity disclosed; no zero-benefit outcomes; no random rewards for video ads | The checklist in ch. 09 | [VERIFIED 2026-12-17] [D5] |
| **Rewarded video ads** | Player-initiated, never a progress gate, non-random developer-product rewards, eligibility thresholds | Ch. 09 row 6 | [VERIFIED 2026-12-17] [D10] |
| **Kids & Select content** | Content questionnaire ratings (Minimal/Mild for Kids; up to Moderate 9+ for Select), safety review | Answer the questionnaire honestly; keep broad-audience thumbnails within the content limits (ch. 10) | [VERIFIED 2026-12-17] [D2][D11] |
| **Non-unique experiences** | Near-copies of existing games are deprioritized | Original title, art, metadata and place file | [VERIFIED 2026-12-17] [D1] |
| **US 18+ DevEx rate** | 100% of playtime on R15, a qualifying custom rig, or no visible avatar | Avatar settings, no R6 option anywhere | [VERIFIED 2026-12-17] [D4] |

## Laws behind Roblox's rules (summary)

| Rule | Scope (as summarized) | What it means for your design | Status |
|---|---|---|---|
| **EU Digital Services Act, Art. 28 guidelines on protecting minors** (published July 2025) | Private-by-default settings for minors, age assurance beyond self-declaration, curbs on addictive design (infinite scroll, streak pressure), transparency on virtual currency | No punitive streak wipes (use a grace day); transparent prices and purchase confirmations; no nagging upsell loops | [VERIFY] [R30] |
| **UK Online Safety Act (Ofcom children's codes) and the ICO Children's Code, standard 13 on nudge techniques** (in force 2025) | Age-appropriate risk protection; no nudges that exploit children's biases | Keep report/mute controls unobstructed; no false-hierarchy buttons (a giant glowing "Buy" next to a hidden grey "No thanks") | [VERIFY] [R31] |
| **US COPPA Rule amendments** (compliance date 22 Apr 2026) and state youth-safety laws | Verifiable parental consent for collecting children's personal data; data minimization | Log only operational analytics through `AnalyticsService`; never put personal data (names, chat text, user-typed strings) in custom fields; no deceptive scarcity or confusing multi-currency tricks in under-13 experiences | [VERIFY] [R32] |

## The practical test

Before shipping any monetization or retention feature, ask:

1. Would I be comfortable if a parent watched their 9-year-old use this?
2. Would it still exist if nobody tracked playtime? (ch. 05)
3. Can a player who never pays still reach the best moments?
4. Is every random outcome's probability visible before purchase?

Four yeses, ship it. Anything else, redesign.
