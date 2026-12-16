
# redmines
# trigger any mines near by
execute as @e[type=minecraft:armor_stand,tag=mine] at @s if entity @e[type=minecraft:creeper,distance=..5,tag=mine] run tag @s add tripped
# if player is close trip mine
execute as @e[type=minecraft:armor_stand,tag=redmine] at @s if entity @a[distance=..1,team=Blue] run tag @s add tripped
execute as @e[type=minecraft:armor_stand,tag=redmine] at @s if block ~ ~ ~ minecraft:air run tag @s add tripped
# summon creeper on tripped mine
execute as @e[type=minecraft:armor_stand,tag=redmine,tag=tripped] at @s run summon minecraft:creeper ~ ~1 ~ {ExplosionRadius:2b,Fuse:0,Tags:["mine"],CustomName:{text:"a ",extra:[{text:"Mine",color:"red"}]}}
# summon areacloud clean up forceload
execute as @e[type=minecraft:armor_stand,tag=redmine,tag=tripped] at @s if entity @e[type=minecraft:armor_stand,distance=..3,tag=mine] run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:20,Tags:["cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
# kill armour stand
execute as @e[type=minecraft:armor_stand,tag=redmine,tag=tripped] run kill @s

# blue mines
# trigger any mines near by
execute as @e[type=minecraft:armor_stand,tag=mine] at @s if entity @e[type=minecraft:creeper,distance=..5,tag=mine] run tag @s add tripped
# if player is close trip mine
execute as @e[type=minecraft:armor_stand,tag=bluemine] at @s if entity @a[distance=..1,team=Red] run tag @s add tripped
execute as @e[type=minecraft:armor_stand,tag=bluemine] at @s if block ~ ~ ~ minecraft:air run tag @s add tripped
# summon creeper on tripped mine
execute as @e[type=minecraft:armor_stand,tag=bluemine,tag=tripped] at @s run summon minecraft:creeper ~ ~1 ~ {ExplosionRadius:2b,Fuse:0,Tags:["mine"],CustomName:{text:"a ",extra:[{text:"Mine",color:"blue"}]}}
# summon areacloud clean up forceload
execute as @e[type=minecraft:armor_stand,tag=bluemine,tag=tripped] at @s if entity @e[type=minecraft:armor_stand,distance=..3,tag=mine] run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:20,Tags:["cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
# kill armour stand
execute as @e[type=minecraft:armor_stand,tag=bluemine,tag=tripped] run kill @s


# remove forceloaded mine chunks
execute as @e[type=minecraft:area_effect_cloud,tag=cleanup] at @s run forceload remove ~ ~
