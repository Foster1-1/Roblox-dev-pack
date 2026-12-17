---
name: monetization-compliance
description: Design, implement and review Roblox monetization that earns without breaking rules or trust. Use for passes, developer products, starter packs, price ladders, subscriptions, Roblox Plus, rewarded video ads, regional pricing, Creator Rewards, the US 18+ DevEx rate, paid random items and PolicyService, the reward-feed rule, and youth-protection design checks.
---

# Roblox monetization and compliance

## Goal

A shop that converts after the fun, a price for every kind of spender, nothing that buys power, and zero policy risk. Monetization feeds ranking (spend days, Robux per user), and bad monetization drags the like ratio, which drags reach.

Source of truth: playbook ch. 09 (streams and rules, checked against Roblox docs on 17 Dec 2026) and ch. 13 (compliance). Re-check any rule before shipping; they change.

## Design order

1. **Fun first.** No offer before the first win.
2. **Starter pack** (49–99 R$, absurd value) once, right after the first win.
3. **Cheap frequent consumables:** revives, protection, boosts, server-wide gifts.
4. **Passes:** a gateway convenience pass (99–199 R$), then cool-looking ability/tool passes and multipliers (349–499 R$), VIP.
5. **A full ladder** up to ~2,400 R$; bigger currency packs show their better value.
6. **Subscription** once there's a weekly update habit: all-inclusive daily perks; keep a Robux fallback.

**Never:** pay-to-win, power in random boxes, overhyped products, paywalled quality of life, confusing multi-currency tricks.

## Implementation checklist

- [ ] **Receipts idempotent** (`datastore-persistence`; template `Receipts.luau`).
- [ ] **Prices read at runtime** (`GetProductInfoAsync`), never hard-coded in UI; show `PriceDiscountDetails` for Roblox Plus discounts.
- [ ] **Regional pricing on.** Developer products need dynamic prices: `MarketplaceService:GetUsersPriceLevelsAsync` at join, never cached for the session. Gifts only when the sender's price level ≥ the recipient's; trades only between equal levels.
- [ ] **Paid random items** (crates, eggs, spins, random trail steps):
  - On join, `PolicyService:GetPolicyInfoForPlayerAsync(player)`; if `ArePaidRandomItemsRestricted`, disable Robux-funded rolls (including currency bought with Robux) and offer direct purchase or earnable paths; if `IsPaidItemTradingAllowed` is false, disable trading of paid items.
  - Odds shown before every direct or indirect purchase, totaling exactly 100% (rounded to at least 4 places after the first non-zero digit, with a disclaimer), with an Info popup.
  - A paid chain ending in a "free" random item, and a paid shop refresh, count as paid random items.
  - Pity disclosed; every outcome gives a non-zero benefit.
- [ ] **Rewarded video ads** (if eligible: 2,000+ monthly unique visitors, publisher 13+ with 2FA and ID, approved questionnaire, no free-form creation/strong language/romance/private hangouts): player-initiated, never a progress gate; the reward is a non-random developer product you normally sell, granted when the video finishes; never Robux; `AdService:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo)` right before showing the offer; *Exclude likely spenders* only when the same reward is sold for Robux. **No random rewards for ads.**
- [ ] **Roblox Plus:** offer the subscription only via `PromptRobloxSubscriptionPurchase` in your game (that's what pays the referral bounty).
- [ ] **External links** through Creator Hub Share Links (Audience Expansion rewards).
- [ ] **US 18+ rate:** avatar settings R15 Only (or a qualifying custom rig / no visible avatar); no R6 anywhere; R15 animation packs. `Player:PromptAgeCheck()` at a calm moment for unverified players.
- [ ] **No reward-driven media feeds:** never reward watching or scrolling a feed of videos/images/stories that autoplays, loops or scrolls itself.

## The pre-ship test (every monetization or retention feature)

1. Would a parent watching their 9-year-old be comfortable with it?
2. Would it still exist if nobody tracked playtime?
3. Can a player who never pays still reach the best moments?
4. Is every random outcome's probability visible before purchase?
5. Does the decline button look as clickable as the buy button?

Anything other than yes: redesign.

## Review workflow

1. `script_grep` for `MarketplaceService`, `ProcessReceipt`, `PromptProductPurchase`, `PromptGamePassPurchase`, `PolicyService`, `AdService`, random rolls (`math.random`, `Random.new`, `NextNumber`) near purchases, and hard-coded prices in UI text.
2. Read every script on the purchase path.
3. Check the shop UI against the checklist (odds visible, prices dynamic, decline visible).
4. Test purchases in Studio's test-purchase mode; test the restricted-policy path by forcing the policy branch.

## Output

- The product list with prices and the moment each is offered.
- Checklist results with file references.
- Policy risks found and fixes.
- Revenue levers not yet used (subscriptions, Plus referrals, rewarded video, Share Links, the 18+ rate).

## Next

Wire spend events with `analytics-telemetry`; verify purchase flows with `playtest-qa`; harden grants with `security-economy`.
