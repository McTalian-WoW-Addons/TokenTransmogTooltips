# Debugging & Data Collection Tools

This document covers the debugging tools and data collection aids available in alpha builds of the TokenTransmogTooltips addon. These tools are designed to assist with gathering token data, verifying addon behavior, and troubleshooting issues during development.

**Important**: All tools described in this document are only available in alpha builds (code between `--@alpha@` and `--@end-alpha@` markers). They are automatically stripped from release builds.

## Available Tools

### Item Context Display (Tooltip Enhancement)

**What it does**: Displays the numeric `itemContext` value directly on item tooltips.

**Purpose**: Verify that the addon correctly detects the difficulty/acquisition context of tokens.

**Location**: Automatically appears on token tooltips when hovering over tokens

**Current behavior**: Shows the raw numeric value (e.g., `16` for Mythic)

**Usage**: 
1. Hover over any token item (inventory, chat link, Dungeon Journal, etc.)
2. Look for the numeric context value in the tooltip
3. Cross-reference with `Enum.ItemCreationContext` values

**Common context values**:
- `4` = Raid Finder
- `3` = Normal
- `5` = Heroic
- `6` = Mythic

**Note**: To find the Enum name for a context value, see [DungeonJournalExtractor.lua around Line 21](../../TokenTransmogTooltips/DungeonJournalExtractor.lua) for the full difficulty mappings. While showing the Enum name (e.g., "RaidMythic") would be more user-friendly, this would require reverse-lookup logic that hasn't been implemented yet.

### Appearance & Mod IDs (Transmog Collection UI)

**What it does**: Shows `appearanceID` and `modID` values in the Appearance Journal (Collections > Appearance) tooltips.

**Purpose**: Assist in collecting the appearance and mod IDs needed for token data generation.

**Usage**:
1. Open Collections (Shift+P)
2. Navigate to the Appearances tab
3. Browse to a transmog set
4. Hover over individual pieces
5. The tooltip will include appearance and mod ID information

**When to use**: Cross-checking or manually collecting appearance data when `/tttgen` output needs verification.

### TTT_Debug Global Variable

**What it does**: Exposes the entire `ns.tokenClassAppearanceModInfo` table as a global variable for inspection.

**Purpose**: Inspect the fully aggregated token data structure that the addon uses at runtime.

**Access**: Type `/dump TTT_Debug` in-game (requires an addon like DevTool or similar to display Lua tables)

**Location**: Defined in [tokenClassAppearanceModInfo.lua around Line 37](../../TokenTransmogTooltips/tokenClassAppearanceModInfo.lua)

**Usage scenarios**:
- Verify token IDs are registered correctly
- Check difficulty mappings
- Debug faction-specific token data
- Confirm class/appearance/modID relationships
- Identify duplicate token IDs (addon warns on init if detected)

**Structure**: Matches the data model described in the [add-token-source reference](../../.claude/skills/add-token-source/reference.md)

### Extract Tokens Button (Dungeon Journal)

**What it does**: Extracts token item information from the currently selected raid and difficulty in the Dungeon Journal.

**Purpose**: Automate the identification of token item IDs for a specific raid/difficulty combination.

**Location**: Appears next to the loot tab of the Dungeon Journal when opened

**Implementation**: See [DungeonJournalExtractor.lua around Line 234](../../TokenTransmogTooltips/DungeonJournalExtractor.lua)

**Usage**:
1. Open Dungeon Journal (Shift+J)
2. Select a raid from the dropdown
3. Select a difficulty (LFR, Normal, Heroic, Mythic)
4. Click the "Extract Tokens" button
5. Output will be printed to chat

**Output format**:
```
TokenID: 12345, Context: MYTHIC, Slot: HELM, Classes: Death Knight, Demon Hunter, Warlock
TokenID: 12346, Context: MYTHIC, Slot: SHOULDERS, Classes: Death Knight, Demon Hunter, Warlock
...
```

**Important notes**:
- Extracts **Epic quality items from the "Other" slot** (where tokens are typically listed)
- May include non-token items that can be manually filtered/ignored
- The slot detection is best-effort based on tooltip keyword matching
- Class information is parsed from tooltip text

**When to use**: In the `/add-token-source` in-game branch, for raids that wago.tools can't seed. Paste the output, one block per difficulty, into the input file that `make generate_ingame` reads.

### /tttgen Slash Command

**What it does**: Generates raw appearance and modID data using two input modes: **Set Label** (transmog set search) and **Item List** (direct item ID lookup).

**Purpose**: Primary tool for collecting appearance/modID mappings. Set Label mode works for raid sets visible in the Collections UI; Item List mode works for non-raid tokens (open world, vendors, events) whose items aren't part of a named transmog set.

**Implementation**: See [DataGenerator.lua](../../TokenTransmogTooltips/DataGenerator.lua)

**Usage (Set Label mode)**:
1. Type `/tttgen` in chat — the Token Data Generator window opens
2. Ensure the **Set Label** button is selected (default)
3. Enter the raid set label (e.g., "The Voidspire") in the text field
4. Select which inventory slots to include via checkboxes
5. Click **Generate**
6. Copy the output into the `/add-token-source` input file

**Usage (Item List mode)**:
1. Type `/tttgen` in chat — the Token Data Generator window opens
2. Click the **Item List** button to switch modes
3. Paste a list of items into the text area, one per line, in either format:
   - Simple CSV: `itemId, ARMOR_TYPE, SLOT`
   - Lua table: `{ itemId, "ARMOR_TYPE", "SLOT" },`
4. Lines starting with `--` or `#` are treated as comments and skipped
5. Click **Generate**
6. The tool calls `C_TransmogCollection.GetItemInfo()` for each item and produces output grouped by armor type

**When to use Item List mode**: For non-raid tokens (Benthic, Black Empire, Forbidden Reach, etc.) whose appearances are **not** part of a named transmog set in the Collections UI. This replaces the need for one-off DataGen scripts.

**Output structure (Set Label mode)**:

The command generates two main sections:

#### TEMPLATE Block
```
### CLASS - Set Name - DIFFICULTY
SLOT, appearanceID, modID
SLOT, appearanceID, modID
...
```

**Purpose**: Machine-readable format that `.scripts/ingame_parse.py` reads

**Headers**: `### CLASS - Set Name - Difficulty`. For raids, the difficulty must be `Raid Finder`, `Normal`, `Heroic` or `Mythic`.

#### AUDIT Block
```
### CLASS - Set Name - DIFFICULTY - SLOT
[ ] Source Item Name (modID)
[X] Source Item Name (modID)  ← Pre-selected best match
[ ] Source Item Name (modID)
```

**Purpose**: Manual verification for slots with multiple source items

**Selection**: Mark the correct source with `[X]`, leave others as `[ ]`

**Pre-selection logic**: The tool attempts to auto-select the best match by comparing set name words with source item names (see [DataGenerator.lua around Line 26](../../TokenTransmogTooltips/DataGenerator.lua) `TokenizeWords` and `GetWordOverlapScore`)

**When to use**: Before running `make generate_ingame`. `ingame_parse.py` uses the `[X]` lines over the TEMPLATE pick and stops if a slot has no `[X]`.

**Key behaviors**:
- If an appearance has multiple sources (different items that grant the same appearance), all are listed in the AUDIT block
- If several modIDs are valid for one appearance, mark each of them `[X]`; they all go into the data
- The TEMPLATE block uses the pre-selected source, but you can change the `[X]` in AUDIT if needed

**Workflow integration**:
1. Run `/tttgen` for each relevant set
2. Paste the whole output into the `/add-token-source` input file
3. Review the AUDIT blocks and move `[X]` where the pick is wrong
4. Run `make generate_ingame` (the skill gives the flags)

#### Item List Mode Output Format

When using Item List mode, the output is structured differently from Set Label mode:

##### TEMPLATE Block
```
### ARMOR_TYPE
  SLOT, appearanceID, { modID1, modID2 }
  SLOT, appearanceID, { modID }
```

**Grouping**: Results are grouped by armor type (CLOTH, LEATHER, MAIL, PLATE) and slot, not by class

**ModIDs**: Multiple modIDs for the same appearance are collected into a single `{ }` array, sorted numerically and deduplicated

##### AUDIT Block
```
The following item IDs returned no appearance data:
  12345
  67890
```

**Purpose**: Lists any item IDs where `C_TransmogCollection.GetItemInfo()` returned nil (item may not exist, not be transmoggable, or data not loaded yet)

If all items resolve successfully, shows: `All items resolved successfully.`

**Workflow integration for non-raid sources**:
1. Collect item IDs from Wowhead, in-game vendors, or quest rewards
2. Build an item list with armor type and slot for each item
3. Paste into `/tttgen` Item List mode and generate
4. Paste the output, with the token lines, into the `/add-token-source` input file
5. Run `make generate_ingame` with `--pattern armor` (the skill gives the flags)

## Data Collection Workflow Overview

The typical flow for collecting token data:

0. **Raids from Vault of the Incarnates onward**: skip steps 1–2; `/add-token-source` seeds everything from wago.tools
1. **Token IDs**: Use "Extract Tokens" button in Dungeon Journal (raid) or `make wowhead_scrape` / manual discovery (non-raid)
2. **Appearance Data**: Use `/tttgen` — Set Label mode for raid sets, Item List mode for non-raid tokens
3. **Verification**: Use TTT_Debug global to inspect final data structure
4. **Testing**: Use Item Context display to verify difficulty detection in-game

## Troubleshooting

### /tttgen produces no output
- Ensure you're viewing a class-specific armor set (not a weapon or cosmetic set)
- Verify the set has items in slots that tokens cover (helm, shoulders, chest, etc.)
- Check that you're on the Sets tab, not Appearances

### Extract Tokens button missing
- Ensure you're running an alpha build
- Verify the Dungeon Journal is fully loaded
- Check that you've selected a raid (not a dungeon)

### Item Context shows unexpected values
- Legacy tokens may show `itemContext = 0` (no difficulty data)
- Some item creation contexts may map to a "non-standard" difficulty (e.g., Extended variants)
- See [DungeonJournalExtractor.lua around Line 21](../../TokenTransmogTooltips/DungeonJournalExtractor.lua) for mappings

### TTT_Debug is nil
- Ensure you're running an alpha build
- The variable is only populated after all Raids/ files load
- wow-build-tools generates alpha builds only if the current git commit is not tagged as a release - even if you have uncommitted changes, it will be a release build if the last commit is tagged
- Try reloading UI (`/reload`) if accessed too early

## Future Enhancements

### Item Context Display - Enum Name Lookup

**Current State**: Item Context tooltip shows only the numeric value (e.g., `16`)

**Enhancement**: Display the Enum name alongside the numeric value (e.g., `16 (RaidMythic)`)

**Implementation Approach**: 
Since WoW Lua enums are tables, they can be reverse-looked up by iterating through the table to find the key that matches the numeric value:

```lua
local function GetEnumName(enumTable, value)
  for name, enumValue in pairs(enumTable) do
    if enumValue == value then
      return name
    end
  end
  return nil
end

-- Usage: GetEnumName(Enum.ItemCreationContext, 16) → "RaidMythic"
```

**Benefits**:
- Faster visual identification of difficulty during data collection
- Reduces need to cross-reference numeric values with mappings
- Improves overall data extraction workflow efficiency
- Eliminates potential for misidentifying context values
