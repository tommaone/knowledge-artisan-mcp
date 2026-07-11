# Chaos Knights — Disposition & Detachment Strategy

**Last updated:** 2026-07-11 (11th edition rules, verified from 40k.app)

## Overview

Chaos Knights (CK) in 11th edition Warhammer 40k use a **Disposition Point (DP)** system. At 2000pts (Strike Force), you get 3DP to spend on:

- **Dispositions** (1DP each) — mission-agnostic strategic playstyle. You MUST pick 1 from the 5 available.
- **Detachments** (1-3DP each) — battlefield role and rule package. Spend remaining DP.

You can run a single 3DP detachment, or combine a 2DP + 1DP, or three 1DPs.

## Disposition Ranking (best to worst)

| Tier | Disposition | Why |
|------|-------------|-----|
| 🟢 **S** | **Purge the Foe** | CK kills things. Every unit contributes. Natural fit. |
| 🟢 **S** | **Take and Hold** | With Iconoclast cheap bodies hold objectives. Without: tough Knights still work. |
| 🟡 **A** | **Priority Assets** | Protect key Knights. OK but CK wants to push, not castle. |
| 🟠 **B** | **Disruption** | Screening/control. Low model count struggles here. |
| 🔴 **C** | **Reconnaissance** | Action-heavy. Worst for CK — big bases, few units, can't do actions effectively. |

**Key constraint:** Actions are bad in 11th edition, per user. Purge and Take and Hold are the only viable competitive picks.

## Detachment Rules

All rules verified from 40k.app official 11e database. See `data/config/chaos-knights/detachment_modifiers.json` in the w40k-11e project for the full modifier config.

| Detachment | DP | Disp | Rule | Assessment |
|------------|----|------|------|------------|
| Infernal Lance | 3 | Purge | Malefic Surge — LD test → Empowered: pick one of +3" move, Lethal/Sustained 1, or 5++/6+++. Risk D3 mortals. | **S-tier.** Self-contained, powerful, flexible. Best single-detachment. |
| Houndpack Lance | 2 | Recon | Marked Prey — pick one enemy, all War Dogs get Sustained Hits 1 vs it. 3+ War Dog req. BATTLELINE War Dogs, 3 become CHARACTERS. | **A-tier rules, C-tier disposition.** Excellent War Dog package, locked to Recon. |
| Lords of Dread | 2 | Priority | Tyrannical Court — CHARACTERS +2 OC. 0CP sticky objective once/round if Warlord alive. | **B-tier.** Decent, not strong. |
| Traitoris Lance | 2 | Purge | Paragons of Terror — one extra Dread ability active (2 instead of 1). Doom = +1 to wound vs battle-shocked. | **B-tier.** Weak rule, battleshock-dependent. Purge is the draw. |
| Bastions of Tyranny | 1 | Disrupt | Annihilate the Unworthy — Tyrant +1 to hit vs battle-shocked. | **A-tier value.** 1DP. Situational but Tyrant datasheet is strong. |
| Iconoclast Fiefdom | 1 | TaH | Wretched Thralls — up to 500pts DAMNED units. | **S-tier value.** Fixes CK's only weakness (objectives). Best 1DP in the book. |
| Hunting Warpack | 1 | Recon | Scenting Fear — +6" detection. Ignores Cover upgrade, 5+ FNP strat. | **B-tier.** Solid rules. Recon hurts. |
| Helhunt Lance | 2 | Disrupt | Masters of the Pack — big Knight self-aura when 2+ War Dogs nearby. Only Desecrator/Ruinator benefit. | **C-tier.** Faction's worst detachment. |

## Top Competitive Combinations (3DP at 2000pts)

### 🟢 S-Tier — Tournament level

1. **Infernal Lance** (3DP, Purge). Best single detachment. Self-contained. Run Purge.
2. **Houndpack Lance + Iconoclast Fiefdom** (2+1, TaH). Best rules package. Marked Prey + cheap bodies. 12-18 War Dogs + Cultists. Pick TaH.

### 🟡 A-Tier — Very good

3. **Traitoris Lance + Iconoclast Fiefdom** (2+1, Purge/TaH). Two S-tier dispositions. Pick Purge vs gunlines, TaH vs horde. Weak rules but flexible.
4. **Traitoris Lance + Bastions of Tyranny** (2+1, Purge). Purge + Tyrant buff. Weak rules but efficient DP spend.
5. **Lords of Dread + Iconoclast Fiefdom** (2+1, TaH). Lords is mediocre but Iconoclast carries. +2 OC helps hold.

### Key Rule

**Iconoclast Fiefdom is in every S/A tier combo.** It fixes CK's only real weakness — cheap objective bodies. Any list without it has a harder path to win.

## Gotchas / Traps

- **Helhunt Lance:** Do not take. Masters of the Pack barely does anything (only Desecrator and Ruinator benefit). 2DP locked into Disruption disposition.
- **Traitoris Lance was misrepresented in earlier (fabricated) data** — it does NOT give Sustained Hits or Lethal Hits army-wide. Real rule is Paragons of Terror (one extra Dread ability). Doom gives +1 to wound but only vs battle-shocked targets.
- **Locked-in dispositions can ruin a combo:** Houndpack Lance (Recon) and Helhunt Lance (Disruption) force weak picks. Houndpack's rules are excellent but Recon makes it harder to win.
- **Bastions of Tyranny's rule is weak** — it's good because the Tyrant datasheet is strong and 1DP is cheap, not because the rule itself is good.

## Assumptions

- All analysis at Strike Force (2000pt / 3DP)
- Actions are weak this edition (given user constraint)
- Opponent unknown (all-comers)
- No specific mission pack modifiers
- DAMNED allies from Iconoclast Fiefdom cap at 500pts
- Tyrant datasheet is strong in 11e (user assertion — affects Bastions ranking)
