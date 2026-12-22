<#include "../mcitems.ftl">
{
  "type": "minecraft:ore",
  "config": {
    "size": ${data.frequencyOnChunk},
    "discard_chance_on_air_exposure": 0,
    "targets": [
      <#list data.blocksToReplace as replacementBlock>
      {
        "target": {
          <#if replacementBlock.getUnmappedValue().startsWith("TAG:")>
          "predicate_type": "minecraft:tag_match",
          "tag": "${replacementBlock.asTagEntry()?lower_case}"
          <#elseif replacementBlock.getMappedValue(1).startsWith("#")>
          "predicate_type": "minecraft:tag_match",
          "tag": "${replacementBlock.getMappedValue(1).replace("#", "")}"
          <#else>
          "predicate_type": "minecraft:blockstate_match",
          "block_state": {
            "Name": "${mappedMCItemToRegistryName(replacementBlock)}"
          }
          </#if>
        },
        "state": {
          "Name": "${modid}:${registryname}"
        }
      }<#sep>,
      </#list>
    ]
  }
}
