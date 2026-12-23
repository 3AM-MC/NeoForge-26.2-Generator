# Changelog

## 2026.3-1.0.12.1321-beta

### Fixes

Fixed 10 bugs.

- Biome-entered advancement triggers failed to load because their location conditions did not match the format required by Minecraft 26.2.
- Recipe-crafted advancement triggers failed to load because their recipe condition used an invalid field.
- Recipe-unlocked triggers and recipe unlocking advancements failed to load because their recipe conditions used an invalid field.
- Custom dimensions with a straw bed rule failed to load their dimension type because the rule is no longer supported.
- Structure template pools with ignored blocks failed to load because their block lists did not contain valid block states.
- Generated blocks with gravity support could not compile because they were missing the block codec required by Minecraft 26.2.
- Generated leaves blocks could not compile because they used an outdated view-blocking callback.
- Generated ore generation features failed to load because their configuration and targets did not match the Minecraft 26.2 ore feature format.
- Generated custom features with a generation condition procedure could not compile.
- Biome spawn modifiers for generated entities failed to load because their spawn counts used a removed format.

## 2026.3-1.0.11.1309-beta

### Changes
- Automatic repository selection checks endpoints once in a fixed order and stops at the first healthy candidate.
- When every endpoint fails during automatic selection, official repositories are rechecked after 30 seconds.

## 2026.3-1.0.10.1306-beta

### Fixes
Fixed 20 bugs.
- Generated workspaces using custom features, structure features, environment colors, sky rendering, key mappings, entity state fields, portal setup, or schematic placement referenced APIs that are absent or incompatible in NeoForge 26.2.
- Tree growing and world feature placement procedures resolved configured features through an incorrect registry.
- Datapack element pickers offered removed blocks, entities, and particles.

## 2026.3-1.0.9.125-beta

### New Content
- Block state providers are emitted in the serialization format that Minecraft 26.2 expects for world generation.

### Changes
- Placement offset modifiers use `random_offset` with `xz_spread` and `y_spread` instead of the removed `offset` modifier.
- Block state selectors serialize block states with the `Name` and `Properties` fields.
- Weighted, randomized integer and rule based state providers use the `weighted_state_provider`, `randomized_int_state_provider` and `rule_based_state_provider` identifiers.

### Fixes
- Fixed 7 bugs.
- Inline features inside selectors and patch features carry the `config` section, so generated configured features load again.
- Plant world generation features store their settings under the `config` key.
- Weighted random selectors no longer emit an empty placement list.
- Spring features serialize their fluid block state with the `Name` field.

## 2026.3-1.0.8.111-beta

### Fixes
- Fixed 1 bug.
- Configured features, including biome tree features, now store their settings under the config key required by Minecraft 26.2 world generation.

## 2026.3-1.0.7.108-beta

### Fixes
- Fixed 11 bugs.
- GUI menus and GUI network messages now reference their menu, screen, and packet types by fully qualified name.
- Menu state updates resolve the packet type without depending on automatic imports.

## 2026.3-1.0.6.105-beta

### Fixes
- Fixed 10 bugs.
- Portal, fluid, and plant blocks no longer emit a push reaction constant that Minecraft 26.2 removed.
- Hard coded push reactions were mapped to the 26.2 constants, so liquids and plants keep vanilla piston behaviour.

## 2026.3-1.0.5.102-beta

### Fixes
- Fixed 9 bugs.
- Item capabilities registered for block entities no longer rely on a wrapper constructor that does not exist in Minecraft 26.2.
- Block entity item capabilities resolve through the worldly container interface, so blocks without item access expose no item capability.

## 2026.3-1.0.4.101-beta

### New Content

- Generated GUI containers and GUI network messages now emit their own import block, so containers compile even when the workspace class path cannot be resolved during code generation.
- Pushing reaction values map directly to the Minecraft 26.2 push reaction constants.

### Changes

- Command procedures build command source stacks with the nine argument constructor used by Minecraft 26.2.
- Item removal procedures use the three argument inventory matching call, and swing procedures use the two argument swing call of Minecraft 26.2.
- Rendered models submit the crumbling overlay argument required by the Minecraft 26.2 submit model signature.
- Pose transforms use quaternion multiplication instead of the removed rotation helpers.

### Fixes

- Fixed 8 bugs.

- GUI containers and GUI network messages no longer fail to compile because of missing imports.
- Block elements no longer reference the removed push reaction constant.
- Command procedures no longer fail to compile against the Minecraft 26.2 command source stack.
- Item removal and swing procedures no longer fail to compile against the Minecraft 26.2 player API.
- Living entity, projectile, and block entity renderers no longer fail to compile because of the submit model signature.
- Sky and projectile rendering no longer reference removed pose stack rotation helpers.
- Item procedures no longer reference the removed item activation call on the client player.
- Command result procedures no longer fail to compile because of the command source stack argument count.
## 2026.3-1.0.2.51-beta

### New Content

- Supported versions list now carries the 2026.3 short version, so every MCreator 2026.3.x patch release loads the plugin without a version mismatch.
- Plugin metadata follows the current release metadata, including the updated author and credits entries.

### Changes

- README requirement table references MCreator 2026.3.49611 and documents how the supported versions entries map to the running release.

## 2026.3-1.0.1.49-beta

### New Content

- Minecraft 26.2 generator package with NeoForge, datapack, and resourcepack flavors.
- NeoForge 26.2.0.95 mod workspace on Java 25 with Gradle 9.9.3.
- Data pack format 107.1 and resource pack format 88.0 output.
- Blocks, items, tools, fluids, biomes, dimensions, brewing recipes, fuel values, compost values, and tool conversion support for Minecraft 26.2.
- Automatic repository profile selection for workspaces running on restricted networks, with manual override through a Gradle property.

### Known Limitations

- Flammability and transformability data maps are not available in Minecraft 26.2.
- Data driven brewing and enchantment effect definitions are not available in Minecraft 26.2.
- Custom item renderers and custom model animations are provided without in-game verification.
