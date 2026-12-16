# blue team picks up red flag after it was dropped

# reset dropped flag score
scoreboard players reset $redflagdropped

#give them has flag tag
tag @s add HasRedFlag
tag @s add Rflag_helmet

# if they have the flag then put it on their head
item replace entity @s armor.head with minecraft:red_concrete[minecraft:custom_name={color:"red",italic:0b,text:"Red Flag"},minecraft:custom_model_data={floats:[2.0f]},minecraft:custom_data={ctf:"game"},minecraft:enchantments={"minecraft:binding_curse":1,"minecraft:vanishing_curse":1},minecraft:enchantment_glint_override=0b,minecraft:attribute_modifiers=[{id:"453452",type:"minecraft:armor",amount:2,operation:"add_value",slot:"head"},{id:"187361",type:"minecraft:armor_toughness",amount:1,operation:"add_value",slot:"head"},{id:"821469",type:"minecraft:movement_speed",amount:-0.075,operation:"add_multiplied_base",slot:"head"}]] 1

# remove bossbar
bossbar set minecraft:redflagreset visible false

# tellraw
tellraw @a ["",{text:"\n",type:"text"},{selector:"@s",type:"selector"},{text:" has picked up the ",color:"gray",type:"text"},{text:"Red Flag.",color:"red",type:"text"},{text:"\n",type:"text"}]

#titles
title @a[team=Red] title {text:"ALERT",color:"#D3B312",type:"text"}
title @a[team=Red] subtitle ["",{text:"Your Flag has been picked up!",color:"red",type:"text"}]
title @a[team=Blue] title " "
title @a[team=Blue] subtitle ["",{text:"We picked up their flag.",color:"blue",type:"text"}]

execute as @a[team=Red] at @s run playsound minecraft:entity.ravager.step master @s ~ ~ ~ 1 1
execute as @a[team=Blue] at @s run playsound minecraft:entity.zombie.attack_iron_door master @s ~ ~ ~ .5 .75
# custom sound
execute as @a at @s run playsound minecraft:redflag.taken record @s ~ ~ ~ .5


# take away block on stand and glowing effect
data merge entity @e[type=minecraft:armor_stand,tag=DroppedRedFlag,limit=1] {equipment:{head:{id:"minecraft:air",count:1}}}
effect clear @e[type=minecraft:armor_stand,tag=DroppedRedFlag,limit=1]

# this is a part of the system that lets the flag fall down. But to not let the players just keep digging under it to bury it
scoreboard players reset @e[type=minecraft:armor_stand,tag=DroppedRedFlag] DropFlag
tag @e[type=minecraft:armor_stand,tag=DroppedRedFlag] remove Dropped