#scoreboard players set @s dropflag_fail_safe 0

execute store result storage death Pos[0] double 1.0 run data get entity @s LastDeathLocation.pos[0]
execute store result storage death Pos[1] double 1.0 run data get entity @s LastDeathLocation.pos[1]
execute store result storage death Pos[2] double 1.0 run data get entity @s LastDeathLocation.pos[2]

summon minecraft:marker ~ ~ ~ {Tags:["death","blue"]}
tag @s add this
execute as @e[type=minecraft:marker,tag=death] run function ctf_bobe:blue/fail_safe_ondeath/at_pos
tag @s remove this
