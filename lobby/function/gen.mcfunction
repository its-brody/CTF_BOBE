# if lobby is already made let them know
execute if entity @e[type=minecraft:armor_stand,tag=lobby] run tellraw @s {text:"A lobby already exists!",color:"red",type:"text"}

# unless a lobby was already made then make one
execute unless entity @e[type=minecraft:armor_stand,tag=lobby] run summon minecraft:armor_stand ~ ~ ~ {Silent:1b,Small:1b,Marker:1b,Invisible:1b,Tags:["lobby"]}

# lobby walls
execute as @e[type=minecraft:armor_stand,tag=lobby] at @s run fill ~5 ~-1 ~5 ~-5 ~5 ~-5 minecraft:white_stained_glass hollow
execute as @e[type=minecraft:armor_stand,tag=lobby] at @s run fill ~5 ~5 ~5 ~-5 ~5 ~-5 minecraft:air

# force load lobby
execute as @e[type=minecraft:armor_stand,tag=lobby] at @s run forceload add ~ ~ ~ ~
