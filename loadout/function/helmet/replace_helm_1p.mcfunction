# this one is only different than the other by having it happen to a singular player aka @s


# place blue helm on blue players
item replace entity @s[team=Blue] armor.head with minecraft:leather_helmet[minecraft:custom_name={color:"blue",italic:0b,text:"Blue Helmet"},minecraft:unbreakable={},minecraft:custom_data={blue:"leather",ctf:"game"},minecraft:enchantments={"minecraft:binding_curse":1,"minecraft:vanishing_curse":1},minecraft:attribute_modifiers=[{id:"4565481",type:"minecraft:armor",amount:2,operation:"add_value",slot:"head"},{id:"12312345",type:"minecraft:armor_toughness",amount:1,operation:"add_value",slot:"head"}],minecraft:dyed_color=2195967,minecraft:trim={material:"minecraft:netherite",pattern:"minecraft:tide"},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:trim"]}] 1
# remove flag helmet tag
tag @s[team=Blue] remove Rflag_helmet


# place red helm on red players
item replace entity @s[team=Red] armor.head with minecraft:leather_helmet[minecraft:custom_name={color:"red",italic:0b,text:"Red Helmet"},minecraft:unbreakable={},minecraft:custom_data={red:"leather",ctf:"game"},minecraft:enchantments={"minecraft:binding_curse":1,"minecraft:vanishing_curse":1},minecraft:attribute_modifiers=[{id:"77778431",type:"minecraft:armor",amount:2,operation:"add_value",slot:"head"},{id:"12355741",type:"minecraft:armor_toughness",amount:1,operation:"add_value",slot:"head"}],minecraft:dyed_color=16711680,minecraft:trim={material:"minecraft:netherite",pattern:"minecraft:tide"},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:trim"]}] 1
# remove flag helmet tag
tag @s[team=Red] remove Bflag_helmet
