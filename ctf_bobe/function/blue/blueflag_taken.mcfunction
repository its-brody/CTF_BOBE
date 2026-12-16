
# tellraws and titles for taking flag
# announce the flag was taken to blue
title @a[team=Blue] title {text:"ALERT",color:"#D3B312",type:"text"}
title @a[team=Blue] subtitle {text:"Your Flag has been taken!",color:"blue",type:"text"}
tellraw @a[team=Blue] ["",{text:"\n",type:"text"},{text:"Your Flag has been taken!",bold:1b,color:"blue",type:"text"},{text:"\n",type:"text"}]
# announce to red that they took the flag
title @a[team=Red] title " "
title @a[team=Red] subtitle [{text:"We have their flag!",color:"red",type:"text"},{text:" ⚑",color:"blue",type:"text"}]
tellraw @a[team=Red] ["",{text:"\n",type:"text"},{text:"We have their flag!",bold:1b,color:"red",type:"text"},{text:" ⚑",color:"blue",type:"text"},{text:"\n",type:"text"}]
#announce to anyone who isnt on a team
title @a[team=] title {text:"Blue Flag has been taken!",color:"blue",type:"text"}


# playsound for when flag is taken
# red takes blue flag
execute as @a[team=Red] at @s run playsound minecraft:entity.ravager.step master @s ~ ~ ~ 1 1
execute as @a[team=Blue] at @s run playsound minecraft:entity.zombie.attack_iron_door master @s ~ ~ ~ .5 .75
# custom sound
execute as @a at @s run playsound minecraft:blueflag.taken record @s ~ ~ ~ .5

# dropped flag prepare stuff
# summon invis baby armour stand on them just in case they drop the flag #######REMEMBER TO MAKE THEM INVISIBLE LATER 1B##########
summon minecraft:armor_stand ~ ~ ~ {Small:1b,Marker:1b,Invisible:1b,NoBasePlate:0b,PersistenceRequired:1b,Tags:["DroppedBlueFlag"]}

# kill base flag armour stand
kill @e[type=minecraft:armor_stand,tag=Bbase_flag]

# if player takes flag tag them
tag @s add HasBlueFlag
tag @s add Bflag_helmet

# if they have the flag then put it on their head
item replace entity @s armor.head with minecraft:blue_concrete[minecraft:custom_name={color:"blue",italic:0b,text:"Blue Flag"},minecraft:custom_model_data={floats:[2.0f]},minecraft:custom_data={ctf:"game"},minecraft:enchantments={"minecraft:binding_curse":1,"minecraft:vanishing_curse":1},minecraft:enchantment_glint_override=0b,minecraft:attribute_modifiers=[{id:"45324534",type:"minecraft:armor",amount:2,operation:"add_value",slot:"head"},{id:"4534127",type:"minecraft:armor_toughness",amount:1,operation:"add_value",slot:"head"},{id:"869947",type:"minecraft:movement_speed",amount:-0.075,operation:"add_multiplied_base",slot:"head"}]] 1

# if compasses are on then update locator bar for blue flag
execute if score $givecompass BCTF_setup matches 1 run function ctf_bobe:locator_bar/locator_bar_bflag_away