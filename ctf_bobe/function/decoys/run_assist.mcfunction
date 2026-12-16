
# this is used when the decoys have an issue walking forward

scoreboard objectives add pos_run dummy

#summon marker ^ ^ ^.15 {Tags:["decoy_direction2"]}
summon area_effect_cloud ^ ^-.1 ^.5 {Duration:1,Tags:["decoy_direction2"]}

# get the coordinates of the player and the entity
execute store result score #playerX pos_run run data get entity @s Pos[0] 1000
execute store result score #playerY pos_run run data get entity @s Pos[1] 1000
execute store result score #playerZ pos_run run data get entity @s Pos[2] 1000
execute store result score #targetX pos_run as @e[type=area_effect_cloud,tag=decoy_direction2,limit=1] run data get entity @s Pos[0] 1000
execute store result score #targetY pos_run as @e[type=area_effect_cloud,tag=decoy_direction2,limit=1] run data get entity @s Pos[1] 1000
execute store result score #targetZ pos_run as @e[type=area_effect_cloud,tag=decoy_direction2,limit=1] run data get entity @s Pos[2] 1000

# do the math
scoreboard players operation #targetX pos_run -= #playerX pos_run
scoreboard players operation #targetY pos_run -= #playerY pos_run
scoreboard players operation #targetZ pos_run -= #playerZ pos_run


# apply motion to projectile
execute store result entity @s Motion[0] double 0.001 run scoreboard players get #targetX pos_run
execute store result entity @s Motion[1] double 0.001 run scoreboard players get #targetY pos_run
execute store result entity @s Motion[2] double 0.001 run scoreboard players get #targetZ pos_run

# clean up, ready for the next player
#tag @e[tag=projectile] remove projectile
kill @e[tag=decoy_direction2]

scoreboard objectives remove pos_run

