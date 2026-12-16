# remove force load
execute as @e[type=minecraft:armor_stand,tag=lobby] at @s run forceload remove ~ ~ ~ ~

execute as @e[type=minecraft:armor_stand,tag=lobby] at @s run fill ~5 ~-1 ~5 ~-5 ~5 ~-5 minecraft:air destroy

execute as @e[type=minecraft:armor_stand,tag=lobby] at @s run effect give @a[gamemode=!creative,distance=..13] minecraft:slow_falling 20 0 true

kill @e[type=minecraft:armor_stand,tag=lobby]
