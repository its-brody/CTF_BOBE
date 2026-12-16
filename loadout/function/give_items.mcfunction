

# give leather amour
execute if score $leather_armour ctf_items matches 1.. run give @a[team=Blue] minecraft:leather_chestplate[minecraft:unbreakable={},minecraft:custom_data={blue:"leather",ctf:"game"},minecraft:attribute_modifiers=[{id:"blue.leather.chest",type:"minecraft:armor",amount:4,operation:"add_value",slot:"chest"}],minecraft:dyed_color=2195967,minecraft:trim={material:"minecraft:netherite",pattern:"minecraft:tide"},minecraft:tooltip_display={hidden_components:["minecraft:trim"]}] 1
execute if score $leather_armour ctf_items matches 1.. run give @a[team=Blue] minecraft:leather_leggings[minecraft:unbreakable={},minecraft:custom_data={blue:"leather",ctf:"game"},minecraft:attribute_modifiers=[{id:"blue.leather.legs",type:"minecraft:armor",amount:3,operation:"add_value",slot:"legs"}],minecraft:dyed_color=2195967,minecraft:trim={material:"minecraft:netherite",pattern:"minecraft:tide"},minecraft:tooltip_display={hidden_components:["minecraft:trim"]}] 1
execute if score $leather_armour ctf_items matches 1.. run give @a[team=Blue] minecraft:leather_boots[minecraft:unbreakable={},minecraft:custom_data={blue:"leather",ctf:"game"},minecraft:attribute_modifiers=[{id:"blue.leather.boots",type:"minecraft:armor",amount:2,operation:"add_value",slot:"feet"}],minecraft:dyed_color=2195967,minecraft:trim={material:"minecraft:netherite",pattern:"minecraft:tide"},minecraft:tooltip_display={hidden_components:["minecraft:trim"]}] 1
execute if score $leather_armour ctf_items matches 1.. run give @a[team=Red] minecraft:leather_chestplate[minecraft:unbreakable={},minecraft:custom_data={red:"leather",ctf:"game"},minecraft:attribute_modifiers=[{id:"red.leather.chest",type:"minecraft:armor",amount:4,operation:"add_value",slot:"chest"}],minecraft:dyed_color=16711680,minecraft:trim={material:"minecraft:netherite",pattern:"minecraft:tide"},minecraft:tooltip_display={hidden_components:["minecraft:trim"]}] 1
execute if score $leather_armour ctf_items matches 1.. run give @a[team=Red] minecraft:leather_leggings[minecraft:unbreakable={},minecraft:custom_data={red:"leather",ctf:"game"},minecraft:attribute_modifiers=[{id:"red.leather.legs",type:"minecraft:armor",amount:3,operation:"add_value",slot:"legs"}],minecraft:dyed_color=16711680,minecraft:trim={material:"minecraft:netherite",pattern:"minecraft:tide"},minecraft:tooltip_display={hidden_components:["minecraft:trim"]}] 1
execute if score $leather_armour ctf_items matches 1.. run give @a[team=Red] minecraft:leather_boots[minecraft:unbreakable={},minecraft:custom_data={red:"leather",ctf:"game"},minecraft:attribute_modifiers=[{id:"red.leather.boots",type:"minecraft:armor",amount:2,operation:"add_value",slot:"feet"}],minecraft:dyed_color=16711680,minecraft:trim={material:"minecraft:netherite",pattern:"minecraft:tide"},minecraft:tooltip_display={hidden_components:["minecraft:trim"]}] 1
# give iron armour
execute if score $iron_armour ctf_items matches 1.. run give @a[team=!] minecraft:iron_chestplate[minecraft:custom_data={ctf:"game"}] 1
execute if score $iron_armour ctf_items matches 1.. run give @a[team=!] minecraft:iron_leggings[minecraft:custom_data={ctf:"game"}] 1
execute if score $iron_armour ctf_items matches 1.. run give @a[team=!] minecraft:iron_boots[minecraft:custom_data={ctf:"game"}] 1
# give Diamond armour
execute if score $diamond_armour ctf_items matches 1.. run give @a[team=!] minecraft:diamond_chestplate[minecraft:custom_data={ctf:"game"}] 1
execute if score $diamond_armour ctf_items matches 1.. run give @a[team=!] minecraft:diamond_leggings[minecraft:custom_data={ctf:"game"}] 1
execute if score $diamond_armour ctf_items matches 1.. run give @a[team=!] minecraft:diamond_boots[minecraft:custom_data={ctf:"game"}] 1
# give wood sword
execute if score $wood_sword ctf_items matches 1.. run give @a[team=!] minecraft:wooden_sword[minecraft:custom_data={ctf:"game"}] 1
# give stone sword
execute if score $stone_sword ctf_items matches 1.. run give @a[team=!] minecraft:stone_sword[minecraft:custom_data={ctf:"game"}] 1
# give iron sword
execute if score $iron_sword ctf_items matches 1.. run give @a[team=!] minecraft:iron_sword[minecraft:custom_data={ctf:"game"}] 1
# give diamond sword
execute if score $diamond_sword ctf_items matches 1.. run give @a[team=!] minecraft:diamond_sword[minecraft:custom_data={ctf:"game"}] 1
# give Netherite sword
execute if score $netherite_sword ctf_items matches 1.. run give @a[team=!] minecraft:netherite_sword[minecraft:custom_data={ctf:"game"}] 1
# unbreaking bow
execute if score $unbreaking_bow ctf_items matches 1.. run give @a[team=!] minecraft:bow[minecraft:custom_data={ctf:"game"},minecraft:enchantments={"minecraft:unbreaking":3}] 1
# infinity bow
execute if score $infinity_bow ctf_items matches 1.. run give @a[team=!] minecraft:bow[minecraft:custom_data={ctf:"game"},minecraft:enchantments={"minecraft:infinity":1,"minecraft:unbreaking":3}] 1
execute if score $infinity_bow ctf_items matches 1.. run give @a[team=!] minecraft:arrow 1
# punch bow
execute if score $punch_bow ctf_items matches 1.. run give @a[team=!] minecraft:bow[minecraft:custom_data={ctf:"game"},minecraft:enchantments={"minecraft:punch":1,"minecraft:infinity":1,"minecraft:unbreaking":3}] 1
execute if score $punch_bow ctf_items matches 1.. run give @a[team=!] minecraft:arrow 1
# arrows
execute if score $arrows ctf_items matches 1.. run give @a[team=!] minecraft:arrow[minecraft:custom_data={ctf:"game"}] 64
# pickaxe
execute if score $pickaxe ctf_items matches 1.. run give @a[team=!] minecraft:iron_pickaxe[minecraft:custom_data={ctf:"game",safe:"pick_axe"},minecraft:enchantments={"minecraft:unbreaking":3}] 1
# axe
execute if score $axe ctf_items matches 1.. run give @a[team=!] minecraft:iron_axe[minecraft:custom_name={color:"white",italic:0b,text:"Iron Axe",extra:[{color:"dark_gray",italic:0b,text:" (Tool)"}]},minecraft:lore=[{color:"red",text:"This is weak, and"},{color:"red",text:"not a weapon."}],minecraft:custom_data={ctf:"game",safe:"axe"},minecraft:enchantments={"minecraft:unbreaking":3},minecraft:attribute_modifiers=[{id:"armor",type:"minecraft:attack_damage",amount:4,operation:"add_value",slot:"mainhand"},{id:"434485",type:"minecraft:attack_speed",amount:-0.85,operation:"add_multiplied_base",slot:"mainhand"}]] 1
# shovel
execute if score $shovel ctf_items matches 1.. run give @a[team=!] minecraft:iron_shovel[minecraft:custom_data={ctf:"game",safe:"shovel"},minecraft:enchantments={"minecraft:unbreaking":3}] 1
# shield
execute if score $shield ctf_items matches 1.. run give @a[team=!] minecraft:shield[minecraft:custom_data={ctf:"game"}] 1
# end chest
execute if score $end_chest ctf_items matches 1.. run give @r[limit=1,team=Blue] minecraft:ender_chest[minecraft:custom_data={ctf:"game"}] 1
execute if score $end_chest ctf_items matches 1.. run give @r[limit=1,team=Red] minecraft:ender_chest[minecraft:custom_data={ctf:"game"}] 1
# Swordsmen
execute if score $swordsmen ctf_items matches 1.. run give @a[team=Red] minecraft:skeleton_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"red",italic:0b,text:"Swordsmen"},minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:skeleton",DeathLootTable:"0",Team:"Red",PersistenceRequired:1b,Health:30.0f,active_effects:[{id:"minecraft:fire_resistance",amplifier:6b,duration:199980,show_particles:0b}],attributes:[{id:"minecraft:max_health",base:30},{id:"minecraft:movement_speed",base:0.29}],equipment:{mainhand:{id:"minecraft:stone_sword",count:1},feet:{id:"minecraft:leather_boots",components:{"minecraft:dyed_color":16711680},count:1},legs:{id:"minecraft:leather_leggings",components:{"minecraft:dyed_color":16711680},count:1},chest:{id:"minecraft:leather_chestplate",components:{"minecraft:dyed_color":16711680},count:1},head:{id:"minecraft:leather_helmet",components:{"minecraft:unbreakable":{},"minecraft:dyed_color":16711680},count:1}},drop_chances:{mainhand:0.0f,offhand:0.0f,feet:0.0f,legs:0.0f,chest:0.0f,head:0.0f}},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
execute if score $swordsmen ctf_items matches 1.. run give @a[team=Blue] minecraft:skeleton_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"blue",italic:0b,text:"Swordsmen"},minecraft:custom_model_data={floats:[4.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:skeleton",DeathLootTable:"0",Team:"Blue",PersistenceRequired:1b,Health:30.0f,active_effects:[{id:"minecraft:fire_resistance",amplifier:6b,duration:199980,show_particles:0b}],attributes:[{id:"minecraft:max_health",base:30},{id:"minecraft:movement_speed",base:0.29}],equipment:{mainhand:{id:"minecraft:stone_sword",count:1},feet:{id:"minecraft:leather_boots",components:{"minecraft:dyed_color":19967},count:1},legs:{id:"minecraft:leather_leggings",components:{"minecraft:dyed_color":19967},count:1},chest:{id:"minecraft:leather_chestplate",components:{"minecraft:dyed_color":19967},count:1},head:{id:"minecraft:leather_helmet",components:{"minecraft:unbreakable":{},"minecraft:dyed_color":19967},count:1}},drop_chances:{mainhand:0.0f,offhand:0.0f,feet:0.0f,legs:0.0f,chest:0.0f,head:0.0f}},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
# bowmen
execute if score $bowmen ctf_items matches 1.. run give @a[team=Red] minecraft:skeleton_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"red",italic:0b,text:"Bowmen"},minecraft:custom_model_data={floats:[2.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:skeleton",DeathLootTable:"0",Team:"Red",PersistenceRequired:1b,Health:20.0f,active_effects:[{id:"minecraft:fire_resistance",amplifier:6b,duration:199980,show_particles:0b}],attributes:[{id:"minecraft:max_health",base:20}],equipment:{feet:{id:"minecraft:leather_boots",components:{"minecraft:dyed_color":16711680},count:1},legs:{id:"minecraft:leather_leggings",components:{"minecraft:dyed_color":16711680},count:1},chest:{id:"minecraft:leather_chestplate",components:{"minecraft:dyed_color":16711680},count:1},head:{id:"minecraft:leather_helmet",components:{"minecraft:unbreakable":{},"minecraft:dyed_color":16711680},count:1}},drop_chances:{feet:0.0f,legs:0.0f,chest:0.0f,head:0.0f}},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
execute if score $bowmen ctf_items matches 1.. run give @a[team=Blue] minecraft:skeleton_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"blue",italic:0b,text:"Bowmen"},minecraft:custom_model_data={floats:[5.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:skeleton",DeathLootTable:"0",Team:"Blue",PersistenceRequired:1b,Health:20.0f,active_effects:[{id:"minecraft:fire_resistance",amplifier:6b,duration:199980,show_particles:0b}],attributes:[{id:"minecraft:max_health",base:20}],equipment:{feet:{id:"minecraft:leather_boots",components:{"minecraft:dyed_color":19967},count:1},legs:{id:"minecraft:leather_leggings",components:{"minecraft:dyed_color":19967},count:1},chest:{id:"minecraft:leather_chestplate",components:{"minecraft:dyed_color":19967},count:1},head:{id:"minecraft:leather_helmet",components:{"minecraft:unbreakable":{},"minecraft:dyed_color":19967},count:1}},drop_chances:{feet:0.0f,legs:0.0f,chest:0.0f,head:0.0f}},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
# sentry
execute if score $sentry ctf_items matches 1.. run give @a[team=Red] minecraft:skeleton_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"red",italic:0b,text:"Sentry"},minecraft:lore=["Doesn't move"],minecraft:custom_model_data={floats:[3.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:skeleton",DeathLootTable:"0",Team:"Red",PersistenceRequired:1b,Health:25.0f,active_effects:[{id:"minecraft:slowness",amplifier:10b,duration:3999600,show_particles:0b},{id:"minecraft:fire_resistance",amplifier:6b,duration:199980,show_particles:0b}],attributes:[{id:"minecraft:max_health",base:25},{id:"minecraft:movement_speed",base:0}],equipment:{feet:{id:"minecraft:leather_boots",components:{"minecraft:dyed_color":16711680},count:1},legs:{id:"minecraft:leather_leggings",components:{"minecraft:dyed_color":16711680},count:1},chest:{id:"minecraft:leather_chestplate",components:{"minecraft:dyed_color":16711680},count:1},head:{id:"minecraft:leather_helmet",components:{"minecraft:unbreakable":{},"minecraft:dyed_color":16711680},count:1}},drop_chances:{feet:0.0f,legs:0.0f,chest:0.0f,head:0.0f}},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
execute if score $sentry ctf_items matches 1.. run give @a[team=Blue] minecraft:skeleton_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"blue",italic:0b,text:"Sentry"},minecraft:lore=["Doesn't move"],minecraft:custom_model_data={floats:[6.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:skeleton",DeathLootTable:"0",Team:"Blue",PersistenceRequired:1b,Health:25.0f,active_effects:[{id:"minecraft:fire_resistance",amplifier:6b,duration:199980,show_particles:0b}],attributes:[{id:"minecraft:max_health",base:25},{id:"minecraft:movement_speed",base:0}],equipment:{feet:{id:"minecraft:leather_boots",components:{"minecraft:dyed_color":19967},count:1},legs:{id:"minecraft:leather_leggings",components:{"minecraft:dyed_color":19967},count:1},chest:{id:"minecraft:leather_chestplate",components:{"minecraft:dyed_color":19967},count:1},head:{id:"minecraft:leather_helmet",components:{"minecraft:unbreakable":{},"minecraft:dyed_color":19967},count:1}},drop_chances:{feet:0.0f,legs:0.0f,chest:0.0f,head:0.0f}},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
# decoy
execute if score $decoy ctf_items matches 1.. run give @a[team=!] wither_skeleton_spawn_egg[can_place_on=[{blocks:"#minecraft:all"}],entity_data={id:"minecraft:mannequin",PersistenceRequired:1b,Health:10f,Tags:["decoy","new_spawn"],attributes:[{id:"minecraft:max_health",base:10}]},custom_model_data={floats:[1]},custom_name={"bold":true,"color":"yellow","italic":false,"text":"Decoy"},lore=[{"color":"gray","italic":false,"text":"Place a running Decoy of yourself"}],minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}]
# landmine
execute if score $landmine ctf_items matches 1.. run give @a[team=Red] minecraft:enderman_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"red",italic:0b,text:"Land Mine"},minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:silverfish",Silent:1b,Tags:["redmine","mine"]},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
execute if score $landmine ctf_items matches 1.. run give @a[team=Blue] minecraft:enderman_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"blue",italic:0b,text:"Land Mine"},minecraft:custom_model_data={floats:[2.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:silverfish",Silent:1b,Tags:["bluemine","mine"]},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
# tnt
execute unless score $adventure_on BCTF_setup matches 1 if score $tnt ctf_items matches 1.. run give @a[team=!] minecraft:spider_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={bold:1b,italic:0b,text:"Primed TNT"},minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:tnt",fuse:40},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
execute if score $adventure_on BCTF_setup matches 1 if score $tnt ctf_items matches 1.. run give @a[team=!] minecraft:spider_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={bold:1b,italic:0b,text:"Primed TNT"},minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:creeper",Invulnerable:1b,ExplosionRadius:4b,ignited:1b,CustomName:"Primed TNT",attributes:[{id:"minecraft:knockback_resistance",base:1},{id:"minecraft:movement_speed",base:0}]},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
# grenade
execute if score $grenade ctf_items matches 1.. run give @a[team=!] minecraft:snowball[minecraft:custom_name={color:"dark_gray",italic:0b,text:"Grenade"},minecraft:lore=[{color:"red",italic:0b,text:"(Not for close-range)"},"Triggers when 0.5m","away from a block"],minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={ctf:"game",spball:1b}] 1
# bridge egg
execute if score $bridge_egg ctf_items matches 1.. run give @r[limit=1,team=Red] minecraft:egg[minecraft:custom_name={color:"red",italic:0b,text:"Bridge Egg"},minecraft:lore=[{color:"gray",text:"Throw to make an impromptu bridge."}],minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={bridge:1b,ctf:"game"}] 1
execute if score $bridge_egg ctf_items matches 1.. run give @r[limit=1,team=Blue] minecraft:egg[minecraft:custom_name={color:"blue",italic:0b,text:"Bridge Egg"},minecraft:lore=[{color:"gray",text:"Throw to make an impromptu bridge."}],minecraft:custom_model_data={floats:[2.0f]},minecraft:custom_data={bridge:2b,ctf:"game"}] 1
# ender pearl
execute if score $ender_pearl ctf_items matches 1.. run give @a[team=!] minecraft:ender_pearl[minecraft:lore=[{color:"red",text:"Disables flag interaction"},{color:"red",text:"for 10 seconds"}],minecraft:custom_data={ctf:"game"}] 1
# bread
execute if score $bread ctf_items matches 1.. run give @a[team=!] minecraft:bread 16
# chicken
execute if score $chicken ctf_items matches 1.. run give @a[team=!] minecraft:cooked_chicken 16
# bread
execute if score $steak ctf_items matches 1.. run give @a[team=!] minecraft:cooked_beef 16

# remove 1 score from each
execute if score $leather_armour ctf_items matches 1.. run scoreboard players remove $leather_armour ctf_items 1
execute if score $iron_armour ctf_items matches 1.. run scoreboard players remove $iron_armour ctf_items 1
execute if score $diamond_armour ctf_items matches 1.. run scoreboard players remove $diamond_armour ctf_items 1
execute if score $wood_sword ctf_items matches 1.. run scoreboard players remove $wood_sword ctf_items 1
execute if score $stone_sword ctf_items matches 1.. run scoreboard players remove $stone_sword ctf_items 1
execute if score $iron_sword ctf_items matches 1.. run scoreboard players remove $iron_sword ctf_items 1
execute if score $diamond_sword ctf_items matches 1.. run scoreboard players remove $diamond_sword ctf_items 1
execute if score $netherite_sword ctf_items matches 1.. run scoreboard players remove $netherite_sword ctf_items 1
execute if score $unbreaking_bow ctf_items matches 1.. run scoreboard players remove $unbreaking_bow ctf_items 1
execute if score $infinity_bow ctf_items matches 1.. run scoreboard players remove $infinity_bow ctf_items 1
execute if score $punch_bow ctf_items matches 1.. run scoreboard players remove $punch_bow ctf_items 1
execute if score $arrows ctf_items matches 1.. run scoreboard players remove $arrows ctf_items 1
execute if score $pickaxe ctf_items matches 1.. run scoreboard players remove $pickaxe ctf_items 1
execute if score $axe ctf_items matches 1.. run scoreboard players remove $axe ctf_items 1
execute if score $shovel ctf_items matches 1.. run scoreboard players remove $shovel ctf_items 1
execute if score $shield ctf_items matches 1.. run scoreboard players remove $shield ctf_items 1
execute if score $end_chest ctf_items matches 1.. run scoreboard players remove $end_chest ctf_items 1
execute if score $swordsmen ctf_items matches 1.. run scoreboard players remove $swordsmen ctf_items 1
execute if score $bowmen ctf_items matches 1.. run scoreboard players remove $bowmen ctf_items 1
execute if score $sentry ctf_items matches 1.. run scoreboard players remove $sentry ctf_items 1
execute if score $decoy ctf_items matches 1.. run scoreboard players remove $decoy ctf_items 1
execute if score $landmine ctf_items matches 1.. run scoreboard players remove $landmine ctf_items 1
execute if score $tnt ctf_items matches 1.. run scoreboard players remove $tnt ctf_items 1
execute if score $grenade ctf_items matches 1.. run scoreboard players remove $grenade ctf_items 1
execute if score $steak ctf_items matches 1.. run scoreboard players remove $steak ctf_items 1
execute if score $bread ctf_items matches 1.. run scoreboard players remove $bread ctf_items 1
execute if score $chicken ctf_items matches 1.. run scoreboard players remove $chicken ctf_items 1
execute if score $bridge_egg ctf_items matches 1.. run scoreboard players remove $bridge_egg ctf_items 1
execute if score $ender_pearl ctf_items matches 1.. run scoreboard players remove $ender_pearl ctf_items 1

execute if score $giving_items ctf_items matches 1.. run scoreboard players remove $giving_items ctf_items 1
execute if score $giving_items ctf_items matches 1.. run function loadout:give_items
