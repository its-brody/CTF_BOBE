# prevent players from going to eachother bases durring grace period
execute as @a[gamemode=!creative,gamemode=!spectator,team=Blue] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..35,tag=redbase] run tag @s add grace_violation
execute as @a[gamemode=!creative,gamemode=!spectator,team=Red] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..35,tag=bluebase] run tag @s add grace_violation
tp @a[tag=grace_violation,team=Blue] @e[type=minecraft:area_effect_cloud,tag=bluebase,limit=1]
tp @a[tag=grace_violation,team=Red] @e[type=minecraft:area_effect_cloud,tag=redbase,limit=1]
execute as @a[tag=grace_violation] at @s run playsound minecraft:entity.enderman.teleport master @s ~ ~ ~
execute as @a[tag=grace_violation] run tellraw @s ["",{text:"\n",type:"text"},{text:"YOU ARE NOT ALLOWED NEAR ENEMIES FLAG DURING GRACE PERIOD",color:"red",type:"text"},{text:"\n",type:"text"}]
tag @a[tag=grace_violation] remove grace_violation
# grace particles
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s positioned ~ ~5 ~ run function ctf_bobe:red/redgrace_particles
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s positioned ~ ~5 ~ run function ctf_bobe:blue/bluegrace_particles

# give teams positive effects while they work on their bases
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run effect give @a[distance=..35,team=Red] minecraft:saturation 2 2 true
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run effect give @a[distance=..35,team=Red] minecraft:speed 1 0 true
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run effect give @a[distance=..35,team=Blue] minecraft:saturation 2 2 true
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run effect give @a[distance=..35,team=Blue] minecraft:speed 1 0 true

# Kill any enemy arrows being shot into base
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run kill @e[type=minecraft:arrow,distance=32..37]
