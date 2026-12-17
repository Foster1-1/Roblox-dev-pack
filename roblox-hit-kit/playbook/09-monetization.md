# 09 · Monetization

Roblox's recommender counts spend days and Robux per user (ch. 03), so good monetization also brings players. Bad monetization costs likes, and likes cost reach.

## Sequence [S13]

1. **Show the fun first.** No offer before the first win.
2. **First offer: a starter pack** (tiny price, absurd value), shown once, right after the first win.
3. **Then cheap, frequent consumables.**
4. **Then the full price ladder,** impulse (~49 R$) up to ~2,400 R$, so every kind of spender has something.

## What sells

- **Cheap frequent consumables:** revives, base locks, boosts, trolls, server-wide gifts. Revives can be a game's #1 product [S13].
- **Cool-looking ability or tool passes** beat plain "2× cash". They don't need to be overpowered.
- **Inconvenience removers:** auto-collect, auto-play, an extra slot.
- **Currency packs** where bigger is clearly better value (show the %).
- **Limited time:** event crates, countdown sales, limited stock, themed bundles.
- **Gifting** to friends sells better than expected.
- **Gifts to the whole server** ("double coins for everyone for 10 min, with your name in the sky"): they sell best in front of an audience, and nobody resents the buyer.
- **Competitive pressure:** rerolls and things people want *because others have them* [S10].
- **Older-audience model:** clans, deep customization, revive/permadeath stakes, paid access to closed betas [S10].

## Presentation

- An attractive shop with 3D displays, one tap away.
- Prompt at the right moment: the end-of-round screen shows one unowned product; if they can't afford it, open the currency shop.
- Robux is pre-paid money and feels less painful to spend than cash, which suits small impulse items; local-currency subscriptions get "real money" scrutiny, so sell them as clear, all-inclusive value (ch. 05).

## Rules

- **Regional pricing on** for everything (below).
- **Cover every price point.** Few players spend (3.8% in a 500-game dataset [R1]), so treat them well.
- **Never overhype** a product. An unhappy spender never spends again.
- **No pay-to-win.** Free players are your CCU and your co-play signal.
- **Replace weak products** instead of piling on more; test prices continuously.
- **Keep the like ratio healthy** (ch. 05): top rewards stay earnable through free play.

## The 7 revenue streams

[VERIFIED 2026-12-17 against the doc cited in each row.]

| Stream | How it pays | Rules and tips |
|---|---|---|
| **1. Passes** (permanent) | 70% of Robux spent; US 18+ rate eligible [D4] | A cheap "gateway" convenience pass (99–199 R$), then multipliers (349–499 R$) and VIP |
| **2. Developer products** (repeatable) | 70%; US 18+ rate eligible [D4] | Starter pack after the first win; revives; server-wide gifts; a timed reward trail with alternating paid and free steps (follow the random-item rules if any step is random) |
| **3. Subscriptions** [D6] | **Local-currency subs: 70% in month 1, 100% from month 2. Robux subs: 70%.** US 18+ rate eligible [D4] | Local currency only through the web, App Store and Google Play; not available in Argentina, China, India, Japan or Türkiye; buyers need ID or phone verification. **Keep a Robux pass or Robux subscription as the fallback** |
| **4. Creator Rewards** [D7] | **Daily:** 5 Robux per Active Spender who plays 10+ minutes, if your game is among the first 3 they launch that day (Active Spender: spent ≥ $9.99 in 60 days, not new or reactivated). **Audience Expansion:** 35% of the first $100 a new or reactivated user spends anywhere on Roblox within 60 days, when you brought them in via a Share Link, direct link or search | Audience Expansion needs a 100+ DAU average over 60 days and an ID-verified creator; 60-day hold. Route every external link through Share Links |
| **5. Roblox Plus** [D9] | **Referral:** up to 750 R$ per new subscriber (250 R$/month for 3 paid months, 60-day hold), only via `MarketplaceService:PromptRobloxSubscriptionPurchase` in your game. **Discounts:** subscribers get 10% off (20% from month 3), **paid by Roblox**; you earn the same. **Private servers:** 70% share, capped at 100 R$ per subscriber, if they spent 60+ min in it in the prior 30 days and it's among their top 5. **Robux transfers:** you get 10% of 10–500 R$ transfers via `PromptRobuxTransferAsync` | Read prices with `GetProductInfoAsync` and show `PriceDiscountDetails`; never hard-code prices in UI |
| **6. Rewarded video ads** [D10] | Earnings = EPM (per 1,000 impressions) × impressions | **Eligibility:** publisher 13+, 2FA and ID verified; game public and unrestricted, averaging **2,000+ unique visitors a month**, with an approved questionnaire; no free-form creation, strong language, romance, or social hangouts with private spaces. **Reward:** a developer product you normally sell, granted when the video finishes; never random, never Robux, never inflationary. Player-initiated only, never a progress gate. Turn on *Exclude likely spenders* only when the same reward is also sold for Robux. API: `AdService:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo)` just before showing the offer, `CreateAdRewardFromDevProductId`, `ShowRewardedVideoAdAsync`, granted through `ProcessReceipt` |
| **7. Regional pricing** [D8] | Regional prices never more than 70% below your default, never above it | On by default for passes and Robux subscriptions; opt-in for developer products, which need dynamically scripted prices via `MarketplaceService:GetUsersPriceLevelsAsync` (levels 1–1000). **Fetch at join, never cache for the session.** Block arbitrage: allow gifts only when the sender's level ≥ the recipient's; trades only between equal levels. Use the Dynamic Price Check tool to find hard-coded prices |

**Also:** paid private servers (price them when squads benefit); avatar items sold in-game (creator + affiliate shares, standard DevEx rate) [VERIFY current shares]; paid access in local currency, which limits who can buy and kills Home-recommendation scale, so keep it for closed betas [VERIFY current percentages].

## The US 18+ rate in practice

If your game qualifies (R15 Only, a qualifying custom rig, or no visible avatar: ch. 02), every eligible Robux spent by a verified US adult converts at 0.0054 instead of 0.0038, **+42.1%**. Older-skewed games with deep monetization benefit most. Prompt unverified players with `Player:PromptAgeCheck()` at a calm moment. Treat any revenue projection built on this as a scenario, not a forecast.

## Paid random items: the compliance checklist

[VERIFIED 2026-12-17 against D5.] Crates, eggs, gacha, spins, reward trails with a random step:

- On join, call `PolicyService:GetPolicyInfoForPlayerAsync(player)`. If `ArePaidRandomItemsRestricted` is true, disable Robux-funded random rolls for that player (including rolls bought with currency bought with Robux) and offer direct purchases or earnable alternatives. If `IsPaidItemTradingAllowed` is false, disable trading of paid items.
- **Show odds** before every direct or indirect purchase. They must total **exactly 100%**; when rounding, keep at least 4 places after the first non-zero digit, with a disclaimer; give an Info popup.
- **These count as paid random items too:** a paid chain that ends in a "free" random item, and a paid shop refresh.
- **Pity systems must be disclosed.** Every outcome must give a non-zero benefit (no skin for a weapon the player doesn't own).
- **Random rewards for watching video ads are prohibited.**

## Numbers to sanity-check a plan

| Metric | p50 | p90 | p99 | Source |
|---|---|---|---|---|
| Share of players who pay | 3.80% overall | | | [R1] |
| Spend per paying player | $0.81 | $8.88 | $86.36 | [R1] |
| ARPPU per game | $0.70 | $2.33 | $55.31 | [R1] |

A diagnostic threshold creators use: under ~2 R$ per DAU with good retention means the shop, not the game, is the problem (ch. 12).
