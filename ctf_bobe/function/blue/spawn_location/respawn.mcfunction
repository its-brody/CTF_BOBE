# Teleport player to respawn location
tp @e[type=minecraft:armor_stand,tag=BlueSpawnPoint,limit=1]

#remove previous spawn location forceloaded area
execute as @e[type=minecraft:area_effect_cloud,tag=Bspawnpoint_cleanup] at @s run forceload remove ~ ~

# forceload new spawn location
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run forceload add ~ ~
