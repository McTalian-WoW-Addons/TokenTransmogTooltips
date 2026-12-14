---
name: add-token-source
description: Add transmog token data for a new raid tier or non-raid token source under TokenTransmogTooltips/Raids/ — wago.tools seed for Vault of the Incarnates onward, pasted in-game extractor output otherwise — then validate and hand off to a PR. Trigger on /add-token-source <name>, "add tokens for <raid>", "new raid tier data", "do we have <raid> tokens".
argument-hint: <raid or source name>
---

# /add-token-source — generate token data for a new source

Scripts write every file; never hand-write data files. Pattern catalog and plan
schema: `.claude/skills/add-token-source/reference.md`.

## Stage 1 — Identify

```bash
make find RAID="<part of the name>"
```

- A journal instance plus a transmog set group whose sets are per class and
  difficulty → **wago branch** (raids from Vault of the Incarnates onward).
- Anything else (older raids, world drops, vendors) → **in-game branch**.
- Stop if `Raids/` already has the source; report the existing folder.
- A tier spread over several raids needs one `--instance` per raid, with the set
  group as `RAID`. Ask the user only when the set group or instances are unclear.

## Stage 2 — Gather (wago branch)

```bash
make generate RAID="<set group>" ARGS='[--instance "..."] [--dir Name]' GEN_ARGS='--out .cache/token-preview'
```

- Read stderr warnings and the plan's `warnings` and `audit` in `.cache/token-plan.json`.
- Group names come from the tokens' first word; rename with
  `ARGS='--group-name Old=New'` only if the user asks.
- Data on PTR only: add `ARGS='--build <build>'` (builds: `https://wago.tools/api/builds`).

## Stage 2 — Gather (in-game branch)

1. Tell the user to paste into `.cache/token-input/<Dir>.txt`, needing an alpha build:
   - token lines: Dungeon Journal "Extract Tokens" (raids, once per difficulty),
     or `make wowhead_scrape ARGS='discover ...'` / hand-typed lines (non-raid);
   - appearance blocks: `/tttgen` Set Label mode, or Item List mode fed by
     `make wowhead_scrape ARGS='pipeline --url "..." --format tttgen'`.
2. Pick the pattern (reference.md): `raid`, or `armor` with a `--source-key`.
3. Run:

```bash
make generate_ingame INPUT=.cache/token-input/<Dir>.txt ARGS='--dir <Dir> --pattern <raid|armor> [--source-key KEY] [--label "<set description>"]' GEN_ARGS='--out .cache/token-preview'
```

- `raid` input must contain only difficulty-labelled blocks; remove World Drop or other sets from the input file first, or the parser fails.
- `--label` keeps one Set Label description when `/tttgen` printed several tiers.
- `--skip <id>` drops tokens with no appearance (jewelry, weapons).
- The Wowhead scraper writes slot `TOKEN` when it cannot tell the slot; edit it in the input file before Stage 2 (the parser rejects it).
- Faction-specific tokens are not supported by the scripts; stop and tell the user.

## Stage 3 — Judge

Spawn `token-audit-reviewer` (`.claude/ROSTER.md`) when the
plan has warnings, a non-empty audit, or the set group lists more than one patch
in `make find`. Pass it the plan path and the set group.

- Apply its `overrides` by editing `.cache/token-plan.json` `gear` entries, then
  re-render (Stage 4). Never edit generated Lua by hand.
- Ask the user each `open_questions` item, one line each, before Stage 4.

## Stage 4 — Generate

Render into the tree; this also registers the source in `Raids/_raids.xml` and,
for wago raids, in `.scripts/wago_compare.py`:

```bash
python3 .scripts/token_gen.py .cache/token-plan.json
```

- Pre-Shadowlands sources go in the alphabetical legacy block: add `--after <Dir>`.

## Stage 5 — Validate

Wago branch: expect `0 different` and tokens `in both` only, then 0 wrong pairs.
On a difference, fix the plan and re-render (Stage 4).

```bash
make seed RAID="<set group>" ARGS='--compare TokenTransmogTooltips/Raids/<Dir>' && make validate_data
```

Both branches:

```bash
make boot_sim
```

- Then `/wow-dev:run-checks --fmt`.
- Add the source under its expansion in the `README.md` list headed
  "It _should_ work with tokens from the following sources".

## Stage 6 — Ship

1. Give the user the in-game checks: alpha build, `/reload`, hover each token at
   every difficulty (and faction); `/dump TTT_Debug` for the merged table.
2. Show `git status` and the generated folder; wait for the user's diff review.
3. Hand off to `/wow-dev:git-workflow`: `feat: add <Source> tier token data`.

## Do not

- Write or patch data files by hand; fix the plan and re-render.
- Commit generated output before the user has reviewed the diff.
- Keep `.cache/` files; they are gitignored scratch.
