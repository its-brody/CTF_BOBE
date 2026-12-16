
scoreboard players set @s decoy_jump_cooldown 20

scoreboard objectives add pos dummy

summon marker ^ ^.4 ^.66 {Tags:["decoy_direction"]}


# get the coordinates of the player and the entity
execute store result score #playerX pos run data get entity @s Pos[0] 1000
execute store result score #playerY pos run data get entity @s Pos[1] 1000
execute store result score #playerZ pos run data get entity @s Pos[2] 1000
execute store result score #targetX pos as @e[type=marker,tag=decoy_direction,limit=1] run data get entity @s Pos[0] 1000
execute store result score #targetY pos as @e[type=marker,tag=decoy_direction,limit=1] run data get entity @s Pos[1] 1000
execute store result score #targetZ pos as @e[type=marker,tag=decoy_direction,limit=1] run data get entity @s Pos[2] 1000

# do the math
scoreboard players operation #targetX pos -= #playerX pos
scoreboard players operation #targetY pos -= #playerY pos
scoreboard players operation #targetZ pos -= #playerZ pos

# summon the projectile entity
#summon sheep ~ ~ ~ {Tags:["projectile"]}

# apply motion to projectile
execute store result entity @s Motion[0] double 0.001 run scoreboard players get #targetX pos
execute store result entity @s Motion[1] double 0.001 run scoreboard players get #targetY pos
execute store result entity @s Motion[2] double 0.001 run scoreboard players get #targetZ pos

# clean up, ready for the next player
#tag @e[tag=projectile] remove projectile
kill @e[tag=decoy_direction]

scoreboard objectives remove pos
