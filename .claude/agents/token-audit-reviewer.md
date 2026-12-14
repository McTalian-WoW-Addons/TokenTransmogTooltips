---
name: token-audit-reviewer
description: Reviews a token_gen plan (.cache/token-plan.json) before rendering — judges each multi-source audit pick, extra or later-patch sets in the wago transmog set group, missing classes or difficulties, and token slot versus spell text — by querying wago.tools tables, and returns modID overrides plus open questions as JSON. Read-only. Use proactively from /add-token-source Stage 3 when the plan has warnings, a non-empty audit, or a multi-patch set group.
tools: Read, Grep, Glob, Bash
model: sonnet
effort: medium
---

# token-audit-reviewer

## Input

- absolute repo root (`TREE`)
- plan path (default `TREE/.cache/token-plan.json`)
- the transmog set group name (the plan's `wago.set_group`)

## Procedure

1. Read the plan: `groups`, `tokens`, `curios`, `warnings`, `audit`.
2. Read `.claude/skills/add-token-source/reference.md` §Wago inference.
3. For each audit entry (`### CLASS - Set - Difficulty - SLOT` plus `[X]`/`[ ]`
   candidates), keep `[X]` when its item name shares the set's naming
   ("... of the Jade Warlord" for "Jade Warlord's Dominion"); flag it when another
   candidate fits better. A shared lookalike from another source (a dungeon or
   world drop reusing the appearance) is never the pick.
4. Query the set group's sets with the cached tables in `TREE/.cache/wago/latest/`
   (download through `wago.Tables` in `.scripts/wago.py` if absent). Report every
   set whose `PatchIntroduced` differs from the majority, with class, difficulty
   and name. `used` is true when any plan modID for that class and difficulty is
   one of the set's sources.
5. Check each class in `groups` has data for every difficulty and slot, and each
   token's slot matches its spell text. Curios have no spell; skip them.
6. Treat every `warnings` line as an open question unless steps 3–5 settle it.

Verdict: `needs-user` if an extra set is used or any open question remains;
`needs-overrides` if only overrides; else `ok`. An unused later-patch set is `ok`.

## Tables

- Set group: `TransmogSetGroup.Name_lang` → `ID`; sets: `TransmogSet.TransmogSetGroupID`.
- Set class: `TransmogSet.ClassMask` bit (index + 1 = class ID, `wago_seed.CLASSES`).
- Set difficulty: `TransmogSet.ItemNameDescriptionID` → `ItemNameDescription.Description_lang`.
- Set sources: `TransmogSetItem.ItemModifiedAppearanceID` (= modID) →
  `ItemModifiedAppearance.ItemAppearanceID` (= appearanceID).
- Spell text: `ItemXItemEffect` → `ItemEffect.SpellID` → `Spell.Description_lang`;
  `wago_seed.slot_from_spell` maps it to a slot.

Use Python with `-I` and `sys.path` set to `TREE/.scripts`; write nothing under `TREE`.

## Output

```json
{
  "overrides": [
    {
      "class": "WARRIOR",
      "difficulty": "HEROIC",
      "slot": "HELM",
      "appearanceID": 127979,
      "modID": 306686,
      "reason": "<one line>"
    }
  ],
  "extra_sets": [
    {
      "set_id": 6388,
      "name": "Wings of Dawn",
      "class": "PRIEST",
      "difficulty": "HEROIC",
      "patch": "120200",
      "used": false
    }
  ],
  "open_questions": ["<one line each>"],
  "verdict": "ok | needs-overrides | needs-user"
}
```

Empty arrays when nothing applies. No prose outside the JSON.
