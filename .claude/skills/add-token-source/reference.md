# Token source reference

Read by `/add-token-source`. Data shape and load order also live in
`docs/agent/conventions.md` §Structure.

## Patterns

| Pattern | When                                          | Data keys                                              | Token value                                                                   | Example                                         |
| ------- | --------------------------------------------- | ------------------------------------------------------ | ----------------------------------------------------------------------------- | ----------------------------------------------- |
| `raid`  | Difficulty-gated raid tokens                  | `RAID_FINDER` `NORMAL` `HEROIC` `MYTHIC`               | `{ Difficulties = { [Enum.ItemCreationContext.RaidX] = group[diff][slot] } }` | `Raids/ManaforgeOmega/`, `Raids/VenomousAbyss/` |
| `armor` | World drops, vendors, events: no item context | one source key, e.g. `THE_FORBIDDEN_REACH`, `NAZJATAR` | `group[slot]` directly (no `Difficulties`)                                    | `Raids/ForbiddenReach/`, `Raids/Benthic/`       |

- `raid` groups are named by class makeup, from the tokens' first word
  (`VENOMWOVEN`, `DREADFUL`); `armor` groups are `CLOTH` `LEATHER` `MAIL` `PLATE`.
- Group names are folder organization only; `ns.shadowlandsMultiClassLookup`
  is the one reader (old Shadowlands group names).
- Curio (any-slot) tokens: each class file builds `["ALL"]` per difficulty, each
  group exposes it, `tokens.lua` merges all groups. Raid pattern only.
- `armor` tokens usable by every class (cloaks, Benthic) use group `*`; the
  renderer merges all armor types for that slot. All tokens `*` = universal
  source (`Benthic` loop style).
- Armor-type sources take one appearance block per armor type and copy it to
  every class of that type.
- Faction tokens (`["ALLIANCE"]`/`["HORDE"]` under a difficulty) exist only in
  older raids; the scripts do not generate them.

## Files per source

```text
Raids/<Dir>/
  _index.lua        ns._Gear.<Dir> = {}
  _index.xml        _index.lua → group includes → tokens.lua
  <group>/
    <class>.lua     ns._Gear.<Dir>.<CLASS>[key][slot][appearanceID] = { modID }
    <group>.lua     ns._Gear.<Dir>["<GROUP>"][key][slot][CLASS] (loads last)
    _index.xml      class files → group file
  tokens.lua        ns.Raids.<Dir>[tokenID] = ...
```

Registration: `Raids/_raids.xml` include (Shadowlands onward in release order,
older content alphabetical), and for wago raids the `RAIDS` list in
`.scripts/wago_compare.py`. `token_gen.py` does both. The toc and specs need no edit;
`xml_load_order_spec.lua` checks every folder is included.

## Plan JSON

```json
{
  "dir": "VenomousAbyss",
  "pattern": "raid",
  "difficulties": ["RAID_FINDER", "NORMAL", "HEROIC", "MYTHIC"],
  "slots": ["HELM", "SHOULDERS", "CHEST", "GAUNTLETS", "LEGGINGS"],
  "groups": [
    {
      "key": "VENOMCAST",
      "name": "Venomcast",
      "classes": ["HUNTER", "SHAMAN", "EVOKER"]
    }
  ],
  "gear": { "HUNTER": { "RAID_FINDER": { "HELM": { "128047": [306973] } } } },
  "tokens": [
    {
      "id": 270916,
      "name": "Venomcast Effigy",
      "group": "VENOMCAST",
      "slot": "HELM"
    }
  ],
  "curios": [{ "id": 270909, "name": "Slumbering Coil Curio" }],
  "wago": { "set_group": "The Venomous Abyss", "instances": [] },
  "warnings": [],
  "audit": "### CLASS - Set - Difficulty - SLOT\n[X] ... picked\n[ ] ... other source"
}
```

- `gear` maps appearanceID (string) → modIDs; several modIDs are allowed.
- `warnings` and `audit` come from the wago seed; the renderer ignores them.
- Slots: `HELM SHOULDERS CLOAK CHEST BELT LEGGINGS BOOTS BRACERS GAUNTLETS`.

## Wago inference (wago_seed.py)

1. Journal instance → encounters → dropped items.
2. Token: spell text "... soulbound ... `<slot>` item appropriate for your class";
   classes from `AllowableClass`. Curio: non-equippable item named "... Curio".
3. Set group: one set per class and difficulty; when a later patch adds more sets
   to the group, the earliest-patch set wins.
4. Within a set slot, the source whose item name best matches the set name wins;
   other candidates are listed in `audit`.
