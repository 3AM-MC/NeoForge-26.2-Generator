"${registryname}_${cbi}": {
  "trigger": "minecraft:location",
  "conditions": {
    "player": {
      "location": {
        "biomes": "${generator.map(field$biome, "biomes")}"
      }
    }
  }
},
