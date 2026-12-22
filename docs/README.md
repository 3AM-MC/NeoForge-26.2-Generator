# Minecraft 26.2 Generator

MCreator generator for Minecraft 26.2.

The plugin ships three flavors:

- `neoforge-26.2` — NeoForge mods with the full element set.
- `datapack-26.2.x` — datapack projects rendered by the NeoForge flavor.
- `resourcepack-26.2.x` — resourcepack projects.

## Requirements

| Component | Version |
| --- | --- |
| MCreator | 2026.3.49611 (any 2026.3.x release) |
| Minecraft | 26.2 |
| NeoForge | 26.2.0.95 |
| Plugin build Java | 25 |
| Generated mod Java | 25 |
| Generated workspace Gradle | 9.9.3 |
| Data pack format | 107.1 |
| Resource pack format | 88.0 |

`plugin.json` lists the short version `2026003` next to the exact `202600349611` build. MCreator
accepts a plugin when the short version of the running release or its exact build number is
listed, so every 2026.3.x patch release loads this plugin.

## Source layout

```text
plugin-branch-2026.3/
├── plugin.json
├── LICENSE
├── build.gradle
├── settings.gradle
├── gradle.properties
├── CHANGELOG.md
├── docs/
│   ├── README.md
│   └── TEST-SELF-CHECK.md
└── src/
    ├── neoforge-26.2/
    ├── datapack-26.2.x/
    └── resourcepack-26.2.x/
```

## Building

```bash
./gradlew build
```

The archive is written to `build/dist/generator-26.2.zip`. It contains `plugin.json`, `LICENSE`, and the three generator directories only.

## Source selection

Generated workspaces resolve Maven repositories from `settings.gradle`. The profile is resolved in this order:

1. Gradle property `mcreatorMavenMirror`
2. Gradle property `networkProfile`
3. Environment variable `MCREATOR_MAVEN_MIRROR`
4. Environment variable `MCREATOR_NETWORK_PROFILE`
5. `auto`

Accepted values are `auto`, `official`, `cn`, and `ru`. In `auto` mode the build checks the official endpoints once in a fixed order and stops at the first failure. It then checks the CN candidates and the RU candidates in order, stopping at the first healthy candidate and reusing the result for any URL already checked during that decision. When every endpoint fails, the official profile is cached as a fallback for 30 seconds only; all other decisions are cached for 30 minutes in `caches/generator-26.2/network-profile.properties` below the Gradle user home. Every build prints a single `[network] profile=... (...)` line naming the profile and where it came from.
