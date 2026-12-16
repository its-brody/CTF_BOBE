### THIS WHOLE COMPASS SYSTEM HAS TURNED INTO A LOCATOR BAR SYSTEM ###
### Still use the word compass for locator bar and its corrosponding scoreboard 'player' ###



# give player compasses

# tag random player
tag @r add compass_spot
# forceload where the chest will go
execute as @a[tag=compass_spot] at @s run forceload add ~ ~
# summon cloud under host at bottom the world
execute as @a[tag=compass_spot] at @s run summon minecraft:area_effect_cloud ~ -60 ~ {Duration:250,Tags:["shulker"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}


# RED Team
# place chest down with compass in it
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s run setblock ~ ~ ~ minecraft:yellow_shulker_box{Items:[{id:"minecraft:compass",components:{"minecraft:item_name":{text:"Enemy's Base",color:"blue",italic:0b},"minecraft:custom_data":{ctf:"item"},"minecraft:lodestone_tracker":{target:{dimension:"minecraft:overworld",pos:[I;0,0,0]},tracked:0b}},count:1,Slot:0b}]} replace

# In copy_pos_to_compass.mcfunction:
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s store result block ~ ~ ~ Items[0].components."minecraft:lodestone_tracker".target.pos[0] int 1 run data get entity @e[type=minecraft:area_effect_cloud,tag=bluebase,limit=1] Pos[0]
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s store result block ~ ~ ~ Items[0].components."minecraft:lodestone_tracker".target.pos[1] int 1 run data get entity @e[type=minecraft:area_effect_cloud,tag=bluebase,limit=1] Pos[1]
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s store result block ~ ~ ~ Items[0].components."minecraft:lodestone_tracker".target.pos[2] int 1 run data get entity @e[type=minecraft:area_effect_cloud,tag=bluebase,limit=1] Pos[2]

# give red team compass
execute as @a[team=Red] at @e[type=minecraft:area_effect_cloud,tag=shulker] run loot give @s mine ~ ~ ~ minecraft:stick[minecraft:custom_data={drop_contents:1b}]


# BLUE Team
# place chest down with compass in it
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s run setblock ~ ~ ~1 minecraft:yellow_shulker_box{Items:[{id:"minecraft:compass",components:{"minecraft:item_name":{text:"Enemy's Base",color:"red",italic:0b},"minecraft:custom_data":{ctf:"item"},"minecraft:lodestone_tracker":{target:{dimension:"minecraft:overworld",pos:[I;0,0,0]},tracked:0b}},count:1,Slot:0b}]} replace

# In copy_pos_to_compass.mcfunction:
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s store result block ~ ~ ~1 Items[0].components."minecraft:lodestone_tracker".target.pos[0] int 1 run data get entity @e[type=minecraft:area_effect_cloud,tag=redbase,limit=1] Pos[0]
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s store result block ~ ~ ~1 Items[0].components."minecraft:lodestone_tracker".target.pos[1] int 1 run data get entity @e[type=minecraft:area_effect_cloud,tag=redbase,limit=1] Pos[1]
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s store result block ~ ~ ~1 Items[0].components."minecraft:lodestone_tracker".target.pos[2] int 1 run data get entity @e[type=minecraft:area_effect_cloud,tag=redbase,limit=1] Pos[2]

# give blue team compass
execute as @a[team=Blue] at @e[type=minecraft:area_effect_cloud,tag=shulker] run loot give @s mine ~ ~ ~1 minecraft:stick[minecraft:custom_data={drop_contents:1b}]


# put bedrock blocks where the shulkers used to be
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s run setblock ~ ~ ~ minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s run setblock ~ ~ ~1 minecraft:bedrock
# unload chunk
execute as @e[type=minecraft:area_effect_cloud,tag=shulker] at @s run forceload remove ~ ~

#remove compass_spot tag
tag @a[tag=compass_spot] remove compass_spot
