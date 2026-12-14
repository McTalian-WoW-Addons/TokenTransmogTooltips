# Seeding token data from wago.tools

`.scripts/wago_seed.py` generates raid tier token data from [wago.tools](https://wago.tools/db2) DB2 exports, without the game client. It feeds `.scripts/token_gen.py`, which writes the `Raids/<Dir>/` files. The `/add-token-source` skill drives the whole flow.

## Usage

Find the journal instance and transmog set group names:

```bash
make find RAID="venom"
```

Generate and register a raid (writes `.cache/token-plan.json`, then `Raids/<Dir>/`):

```bash
make generate RAID="The Venomous Abyss"
```

Preview into another folder instead, without registering:

```bash
make generate RAID="The Venomous Abyss" GEN_ARGS='--out .cache/token-preview'
```

Print the raw token and appearance blocks, including the AUDIT of multi-source slots:

```bash
make seed RAID="Manaforge Omega"
```

A tier spread over several raids takes one `--instance` per raid. `RAID` is then the transmog set group name:

```bash
make seed RAID="The Voidspire" ARGS='--instance "The Voidspire" --instance "The Dreamrift" --instance "March on Quel'\''Danas"'
```

Check existing data against wago:

```bash
make seed RAID="Manaforge Omega" ARGS='--compare TokenTransmogTooltips/Raids/ManaforgeOmega'
```

Downloads are cached in `.cache/wago/`. Pass `ARGS=--refresh` after a patch, or `ARGS='--build <build>'` for a specific game build (PTR, for example).

## How it works

There is no direct token to item table, so the mapping is inferred:

1. Journal instance → encounters → dropped items.
2. A tier token is an item whose spell reads "... a soulbound ... `<slot>` item appropriate for your class". Its classes come from `AllowableClass`.
3. A curio is a non-equippable drop whose name ends in "Curio".
4. The raid's transmog set group has one set per class and difficulty.
5. Within a set slot, the source whose item name best matches the set name is picked; the lowest ID wins ties. Other sources are listed in the AUDIT block.

## Not supported

- Raids before Vault of the Incarnates: the spell text doesn't name the slot.
- Non-raid sources: paste `/tttgen` Item List output and use `make generate_ingame` (see `/add-token-source`).

In-game checks are still worth doing before release.

## Data checks in CI

`.scripts/wago_validate.py` verifies that every `[appearanceID] = { modID, ... }` entry under `Raids/` lists modIDs that exist and belong to that appearance. It runs on PRs that touch the data or scripts.

```bash
make validate_data
```

- If wago.tools can't be reached, CI passes with a warning.
- Data from a patch that wago's default build doesn't have yet will fail. Check it locally with `make validate_data ARGS='--build <build>'`.

CI also runs `--compare` for every supported raid. Add a new raid to `RAIDS` in `.scripts/wago_compare.py`.

```bash
make compare_data
```

The Awakened tokens drop in three raids and live in `Raids/DragonflightAwakened/`. When comparing one of those raids by hand, add `--shared-tokens TokenTransmogTooltips/Raids/DragonflightAwakened/tokens.lua`.

### Known exceptions

`.scripts/wago_exceptions.json` lists token IDs that wago has and a raid's data doesn't, per raid, under the issue that explains them:

```json
{
  "VaultOfTheIncarnates": {
    "missing_tokens": { "<issue number>": [217316, 217317] }
  }
}
```

| Situation | Result |
|---|---|
| Mismatch, listed | pass, printed as known |
| Mismatch, not listed | fail |
| Listed, but no longer mismatched | fail: remove the entry |
