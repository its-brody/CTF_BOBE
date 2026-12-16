tp @a[gamemode=!creative,distance=15..,tag=!host,tag=!notplaying] @s

gamemode survival @a[gamemode=!creative,distance=..15,tag=!host]
effect give @a[gamemode=!creative,distance=..15,tag=!host] minecraft:mining_fatigue 2 100 true
effect give @a[gamemode=!creative,distance=..15,tag=!host] minecraft:saturation 2 1 true
effect give @a[gamemode=!creative,distance=10..15,tag=!host] minecraft:regeneration 5 150 true
effect give @a[gamemode=!creative,distance=..15,tag=!host] minecraft:weakness 2 20 true
clear @a[gamemode=!creative,distance=..15,tag=!host]
xp set @a[gamemode=!creative,distance=..15,tag=!host] 0 levels
xp set @a[gamemode=!creative,distance=..15,tag=!host] 0 points
