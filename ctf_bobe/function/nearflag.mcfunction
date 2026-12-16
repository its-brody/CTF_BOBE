

# kill falling sand near it
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run kill @e[type=minecraft:falling_block,distance=..7]
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run kill @e[type=minecraft:item,distance=..7,nbt={Item:{id:"minecraft:end_rod"}}]


# give saturation up to 19 in their base
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run effect give @a[distance=..10,scores={hungerbar=..19},team=Red] minecraft:saturation 1 0 true
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run effect give @a[distance=..10,scores={hungerbar=..19},team=Blue] minecraft:saturation 1 0 true



# prevent blocks being placed on bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~1 ~5 ~-5 ~4 ~-5 minecraft:air replace #minecraft:all
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s if score $adventure_on BCTF_setup matches 0 run fill ~6 ~1 ~4 ~-6 ~4 ~-4 minecraft:air replace #minecraft:all
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s if score $adventure_on BCTF_setup matches 0 run fill ~4 ~1 ~6 ~-4 ~4 ~-6 minecraft:air replace #minecraft:all
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~1 ~5 ~-5 ~4 ~-5 minecraft:air replace #minecraft:all
# destroy blocks (drop as items) on the level
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s if score $adventure_on BCTF_setup matches 0 if entity @a[distance=..10] run function ctf_bobe:nearflag_layer1


execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s unless block ~ ~ ~ minecraft:end_rod if score $activegame BCTF_setup matches 1 run setblock ~ ~ ~ minecraft:end_rod[facing=down]
