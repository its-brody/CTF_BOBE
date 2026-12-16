execute as @e[type=minecraft:snowball,tag=!spball,nbt={Item:{components:{"minecraft:custom_data":{spball:1b}}}}] at @s run function sp:found_ball
execute as @e[type=minecraft:area_effect_cloud,tag=spitem] unless predicate sp:is_riding_snowball at @s run function sp:landed

execute as @e[type=minecraft:snowball,tag=spball] run function sp:vis_fix
scoreboard players operation .global visfix *= .-1 visfix



execute as @e[type=minecraft:snowball,tag=spball] at @s run playsound minecraft:block.sand.break master @a ~ ~ ~ 1.5 .8
execute as @e[type=minecraft:snowball,tag=spball] at @s run particle minecraft:smoke ~ ~ ~ 0 0 0 0 5 force
