
# +1 score to team with CappedFlag tag
scoreboard players add Red caps 1
scoreboard players set $blueflagdroptimer BCTF_setup 0

# remove hasflag tag if they also have capped tag
tag @s remove HasBlueFlag

# tellraw, titles, and sound effect that a flag has been captured
title @a title " "
title @a subtitle {text:"Red has Captured a flag!",color:"red",type:"text"}
tellraw @a ["",{text:"\n",type:"text"},{text:"Red has Captured a Flag!",bold:1b,color:"red",type:"text"},{text:"\n",type:"text"}]
execute as @a at @s run playsound minecraft:entity.puffer_fish.sting master @s ~ ~ ~ 1 0
# custom sound
execute as @a at @s run playsound minecraft:red.scores record @s ~ ~ ~ .5

# kill armour stand following them around if they cap the flag
kill @e[type=minecraft:armor_stand,tag=DroppedBlueFlag,sort=nearest]

# remove captured tag
tag @s remove RedCappedFlag

# if bombs were given in pregame, then replenish opposite team (unless its only 1cap or its the last cap)
execute if score $cap_landmine ctf_items matches 1 if score $flags2win BCTF_setup matches 2.. unless score Blue caps = $flags2win BCTF_setup run give @a[team=Blue] minecraft:enderman_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={color:"blue",italic:0b,text:"Land Mine"},minecraft:custom_model_data={floats:[2.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:silverfish",Silent:1b,Tags:["bluemine","mine"]},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
execute if score $adventure_on BCTF_setup matches 0 if score $cap_tnt ctf_items matches 1 if score $flags2win BCTF_setup matches 2.. unless score Blue caps = $flags2win BCTF_setup run give @a[team=Blue] minecraft:spider_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={bold:1b,italic:0b,text:"Primed TNT"},minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:tnt",fuse:40},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
execute if score $adventure_on BCTF_setup matches 1 if score $cap_tnt ctf_items matches 1 if score $flags2win BCTF_setup matches 2.. unless score Blue caps = $flags2win BCTF_setup run give @a[team=Blue] minecraft:spider_spawn_egg[minecraft:can_place_on={blocks:"#minecraft:all"},minecraft:custom_name={bold:1b,italic:0b,text:"Primed TNT"},minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={ctf:"game"},minecraft:entity_data={id:"minecraft:creeper",Invulnerable:1b,ExplosionRadius:4b,ignited:1b,CustomName:"Primed TNT",attributes:[{id:"minecraft:knockback_resistance",base:1},{id:"minecraft:movement_speed",base:0}]},minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}] 1
execute if score $cap_grenade ctf_items matches 1 if score $flags2win BCTF_setup matches 2.. unless score Blue caps = $flags2win BCTF_setup run give @a[team=Blue] minecraft:snowball[minecraft:custom_name={color:"dark_gray",italic:0b,text:"Grenade"},minecraft:lore=[{color:"red",italic:0b,text:"(Not for close-range)"},"Triggers when 0.5m","away from a block"],minecraft:custom_model_data={floats:[1.0f]},minecraft:custom_data={ctf:"game",spball:1b}] 1
# decoy replenish
execute if score $cap_decoy ctf_items matches 1 if score $flags2win BCTF_setup matches 2.. unless score Blue caps = $flags2win BCTF_setup run give @a[team=Blue] wither_skeleton_spawn_egg[can_place_on=[{blocks:"#minecraft:all"}],entity_data={id:"minecraft:mannequin",PersistenceRequired:1b,Health:10f,Tags:["decoy","new_spawn"],attributes:[{id:"minecraft:max_health",base:10}]},custom_model_data={floats:[1]},custom_name={"bold":true,"color":"yellow","italic":false,"text":"Decoy"},lore=[{"color":"gray","italic":false,"text":"Place a running Decoy of yourself"}],minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}]

# put flag armour stand back at base
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run summon minecraft:armor_stand ~ ~-.5 ~ {Invulnerable:1b,Marker:1b,Invisible:1b,NoBasePlate:0b,PersistenceRequired:1b,Tags:["Bbase_flag"],equipment:{head:{id:"minecraft:blue_concrete",components:{"minecraft:custom_model_data":{floats:[1.0f]}},count:1}}}

# if compasses are on then update locator bar for blue flag
execute if score $givecompass BCTF_setup matches 1 run function ctf_bobe:locator_bar/locator_bar_bflag_at_base