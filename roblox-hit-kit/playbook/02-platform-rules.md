# 02 · Platform rules

## Audience and devices

- **Age mix.** Roblox's age-checked audience in Q2–Q3 2026 is reported as roughly 35% under 13, 38% aged 13–17 and 27–29% adults globally; in the US, 37% of age-checked daily players were 18+ [VERIFY: Roblox Q3 2026 shareholder letter]. US adults reportedly monetize 50%+ more than under-18s [S12][S13].
- **Adults are the fastest-growing segment,** and Roblox is courting them: older players get deeper, longer games in recommendations [S12], and adult-focused programs (Jumpstart, Incubator) exist [VERIFY current terms].
- **Devices depend on what you measure.**
  - Platform-wide, most daily users are on mobile (~80% in Roblox's 2024 report; ~72% in a 2026 estimate) [VERIFY].
  - Among large games (500+ titles with 1M+ MAU), players split **44.0% mobile + PC, 40.8% PC only, 11.6% mobile only, 0.4% console only** (3.7% touch a console at all) [R1] [VERIFIED 2026-12-17].
  - **Practical rule:** the game must run crash-free on a low-RAM phone, because a crash in minute one counts as a bounce, but its depth must satisfy PC players. Gamepad support is cheap, and console players play long sessions [S14].

## The publishing gate: who can see your game

[VERIFIED 2026-12-17 against D2]

**Default: 16+.** A new public game can launch to age-checked players 16+ (and Trusted Friends) with no fee. You need an account in good standing at least 2 days old, age verification, and an answer to the first age-restricted question of the content questionnaire; answering "No" gives a "Content May Vary" rating and releases the game only to age-checked 16+ users.

**Under-16s only see games in Roblox Kids (5–8) and Roblox Select (9–15).** To get in, you need all of:

| Requirement | Detail |
|---|---|
| Account | In good standing; the game must not have been permanently removed for Community Standards violations |
| Verification | Facial age estimation if under 18, government ID if 18+, plus 2-Step Verification on the creator account |
| Fee or subscription | A one-time, refundable per-game publishing fee **or** 2 consecutive months of Roblox Plus or Premium. Checked only when you publish or update for all ages; if the subscription lapses later, the game stays published. Fee amount reported as 1,000 Robux [VERIFY amount] |
| Content rating | The full questionnaire, rated Minimal or Mild for Kids; Minimal, Mild or Moderate (9+) for Select |
| Evaluation | **100 unique plays by highly engaged, age-checked users within 60 days.** Engagement is checked hourly using account age, play history and platform spend. A safety review of moderation reports and gameplay also applies |

- **History of the bar:** 500 → 250 (19 Aug 2026) → 100 (announced at RDC, live Nov 2026). The bar to *stay* in is 25 highly engaged players (since 16 Jul 2026) [VERIFIED 2026-12-17].
- **Expedited review:** a one-time **refundable 50,000 Robux** fee per game (it was 100,000 earlier in 2026). It speeds the review up; it doesn't lower the standard. The fee is refunded automatically 90 days after the game becomes eligible, or 90 days after payment if it never does, unless the game is permanently removed for severe violations [VERIFIED 2026-12-17]. Developers reported reviews stalling 1–4+ weeks in Nov–Dec 2026 and refund confusion [VERIFY: DevForum threads].
- **The consequence:** a kids' game you can't show to kids burns ad money. One developer ran ads on a kid-themed game behind the gate and got 0 CCU from 800 visits [S8].
- **Decide on day one:** a deliberate 16+ game, or a plan to clear 100 highly engaged players (organic, or a small targeted ad push) before you scale.

## The money

[VERIFIED 2026-12-17 against D3, D4]

- **What reaches you.** Creators receive 70% of the Robux spent on their passes and developer products as Earned Robux. 1,000 R$ spent → 700 Earned Robux → **$2.66** at the standard rate, **$3.78** at the US 18+ rate.
- **Standard DevEx:** 0.0038 USD per Earned Robux. Minimum cash-out 30,000 Earned Robux (= $114). Requirements: 13+, verified email, a DevEx portal account, a W-9 (US) or W-8 (non-US) on file, compliance with the Terms of Use. One completed request per calendar month; about 10 business days the first time, about 5 after.
- **US 18+ rate: 0.0054 USD per Earned Robux (+42.1%),** effective 8 Jun 2026, on Earned Robux from **developer products, passes, subscriptions and private servers** bought by US players verified 18+ (facial age estimation or government ID). The docs don't mention UGC.
  - **Avatar rule.** Player characters must spend **100% of active playtime** as one of:
    - platform avatars on a standard or advanced **R15** rig (set avatar settings to **R15 Only**);
    - custom human-form characters: roughly 1 head, 2 arms, 2 legs, ~12 limb parts or joints spread evenly across the limbs, a torso of at least 2 parts or joints, and full bipedal motion with each joint articulating separately (the FAQ also accepts more than 15 joints *or* more than 15 parts; the two statements don't line up, so meet both if you build a custom rig);
    - custom non-human characters. **No visible player character** (a top-down strategy game, for example) counts as non-human.
  - **R6 is not eligible.** If a player can spawn into or switch to R6 at any point during active playtime, the game is out. Animation packs must be R15. NPCs aren't evaluated. Roblox checks compliance in the background and pulls the rate until issues are fixed.
  - **Raising your verified-adult share:** `Player:PromptAgeCheck()` prompts a player to age-check, and `Player.AgeChecked` (`Enum.AgeCheckStatus`) reads the result [D20]. The docs list no rate limits or platform restrictions; call it from a calm moment (lobby, after a win), never mid-fight [VERIFY limits on device].
- **Coming / rolling out** [VERIFY each]: Roblox Wallet (daily fiat payouts for eligible US creators first), skippable pre-roll video ads, standalone app publishing ("Roblox Everywhere", select top games first), and from January 2027 a Roblox revenue share on creator-negotiated brand deals.

## Policy lines that kill games

- **Reward-driven media feeds** [VERIFIED 2026-12-17, D21]. Since 25 Aug 2026, a game can't be in Kids & Select if it combines **all three**:
  1. a media feed (short-form videos, images or story-style posts);
  2. autoplay, a continuous replay loop, infinite scroll or autoscroll;
  3. a reward, or an implied reward, for continued watching.

  Official Rewarded Video Ads are exempt, because the player starts them and they're rate-limited. This followed scrutiny of Steal an Egg, the #1 game at the time, which was briefly removed and returned without its feed [R35]. Note the scope: it's a Kids & Select eligibility rule, not a platform-wide ban, but a 16+ game built around it has no route to under-16s.
- **Paid random items** must show odds and follow `PolicyService` restrictions (ch. 09) [D5].
- **Near-copies are throttled.** Games whose metadata and place files closely resemble existing games are no longer prioritized for recommendations and may rank lower in search [D1] [VERIFIED 2026-12-17].
- **Clickbait is throttled.** No custom thumbnail means no Home impressions at all [D1]; giveaway titles ("free Robux"), thumbnails that misrepresent the game and mismatched metadata cost visibility [S15][VERIFY exact wording].
