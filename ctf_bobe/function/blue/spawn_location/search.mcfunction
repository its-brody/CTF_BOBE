
# spraed the spawnpoint based off where the flag was placed
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches -60..-40 run spreadplayers ~ ~ 0 25 under -40 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches -41..-20 run spreadplayers ~ ~ 0 25 under -20 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches -21..0 run spreadplayers ~ ~ 0 25 under 0 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 1..20 run spreadplayers ~ ~ 0 25 under 20 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 21..40 run spreadplayers ~ ~ 0 25 under 40 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 41..60 run spreadplayers ~ ~ 0 25 under 60 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 61..80 run spreadplayers ~ ~ 0 25 under 80 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 81..100 run spreadplayers ~ ~ 0 25 under 100 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 101..120 run spreadplayers ~ ~ 0 25 under 120 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 121..140 run spreadplayers ~ ~ 0 25 under 140 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 141..160 run spreadplayers ~ ~ 0 25 under 160 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 161..180 run spreadplayers ~ ~ 0 25 under 180 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 181..200 run spreadplayers ~ ~ 0 25 under 200 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 201..220 run spreadplayers ~ ~ 0 25 under 220 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 221..240 run spreadplayers ~ ~ 0 25 under 240 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 241..260 run spreadplayers ~ ~ 0 25 under 260 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 261..280 run spreadplayers ~ ~ 0 25 under 280 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 281..300 run spreadplayers ~ ~ 0 25 under 300 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score @s flagY matches 300.. run spreadplayers ~ ~ 0 25 under 320 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]

# if spawn armour stand is close enough then tp respawning player to it
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if entity @e[type=minecraft:armor_stand,distance=7..20,tag=BlueSpawnPoint] as @a[scores={respawn_timer=1}] run function ctf_bobe:blue/spawn_location/respawn


# search again if armour stand is too far
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if entity @e[type=minecraft:armor_stand,distance=20..,tag=BlueSpawnPoint] run function ctf_bobe:blue/spawn_location/search
# search again if its too close
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if entity @e[type=minecraft:armor_stand,distance=..7,tag=BlueSpawnPoint] run function ctf_bobe:blue/spawn_location/search
