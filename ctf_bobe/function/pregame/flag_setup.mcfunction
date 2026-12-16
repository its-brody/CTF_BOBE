
# RED TEAM
# tag red team silver fish
execute as @e[type=minecraft:marker,tag=red,tag=flag] run tag @s add redflag_setup
# these commands if flags are too close to each other
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..65,tag=bluebase] run give @a[gamemode=!creative,tag=flagplacer,team=Red] minecraft:pig_spawn_egg[minecraft:custom_name={color:"red",italic:0b,text:"Red Flag"},minecraft:custom_model_data={floats:[1.0f]},minecraft:entity_data={id:"minecraft:marker",Silent:1b,Tags:["flag","red"]}] 1
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..65,tag=bluebase] run tellraw @a[tag=flagplacer,team=Red] ["","\n",{text:"Your Flag must be atleast 60 blocks away from the enemy's flag!",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..65,tag=bluebase] unless entity @a[tag=flagplacer] run tellraw @a[gamemode=creative] ["","\n",{text:"Flags must be atleast 60 blocks away from eachother!",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..65,tag=bluebase] run kill @s
# these commands if flag is placed below y=-58
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if entity @s[y=-64,dy=6] run give @a[gamemode=!creative,tag=flagplacer,team=Red] minecraft:pig_spawn_egg[minecraft:custom_name={color:"red",italic:0b,text:"Red Flag"},minecraft:custom_model_data={floats:[1.0f]},minecraft:entity_data={id:"minecraft:marker",Silent:1b,Tags:["flag","red"]}] 1
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if entity @s[y=-64,dy=6] run tellraw @a[tag=flagplacer,team=Red] ["","\n",{text:"Flag must be placed above Y=-58 Cords.",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if entity @s[y=-64,dy=6] unless entity @a[tag=flagplacer] run tellraw @a[gamemode=creative] ["","\n",{text:"Flag must be placed above Y=-58 Cords.",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if entity @s[y=-64,dy=6] run kill @s
# these commands if flag is placed in water
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if block ~ ~ ~ minecraft:water run give @a[gamemode=!creative,tag=flagplacer,team=Red] minecraft:pig_spawn_egg[minecraft:custom_name={color:"red",italic:0b,text:"Red Flag"},minecraft:custom_model_data={floats:[1.0f]},minecraft:entity_data={id:"minecraft:marker",Silent:1b,Tags:["flag","red"]}] 1
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if block ~ ~ ~ minecraft:water run tellraw @a[tag=flagplacer,team=Red] ["","\n",{text:"Flag can't be placed in water.",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if block ~ ~ ~ minecraft:water unless entity @a[tag=flagplacer] run tellraw @a[gamemode=creative] ["","\n",{text:"Flag can't be placed in water.",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=redflag_setup] at @s if block ~ ~ ~ minecraft:water run kill @s

# summon area effect cloud on marker
execute as @e[type=minecraft:marker,tag=redflag_setup] at @s run summon minecraft:area_effect_cloud ~ ~.25 ~ {Duration:2147483647,Tags:["redbase","base"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}

# if marker is there tell everyone flag has been set
execute if entity @e[type=minecraft:marker,tag=redflag_setup] run tellraw @a ["",{text:"\n",type:"text"},{text:"Red Flag ",color:"red",type:"text"},{text:"has been placed.",color:"gray",type:"text"},{text:"\n",type:"text"}]
execute as @e[type=minecraft:marker,tag=redflag_setup] at @s run forceload add ~ ~

# play sound when fish is alive
execute as @e[type=minecraft:marker,tag=redflag_setup] at @a run playsound minecraft:item.armor.equip_leather master @a ~ ~ ~ 1 0
# kill marker
execute as @e[type=minecraft:marker,tag=redflag_setup] run kill @s


# PRE BUILT BASE SYSTEM
execute if score $bases_on BCTF_setup matches 1 as @e[type=minecraft:area_effect_cloud,tag=redbase,tag=!adjusted] at @s run function ctf_bobe:pregame/setups/prebuilt_bases/red
#############################


# if survival mode game put bedrock under flag
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~-1 ~5 ~-5 ~-1 ~-5 minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~6 ~-1 ~4 ~-6 ~-1 ~-4 minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~4 ~-1 ~6 ~-4 ~-1 ~-6 minecraft:bedrock

# spawn box
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run fill ~1 ~-1 ~1 ~-1 ~-4 ~-1 minecraft:bedrock hollow

# clears blocks above/around the flag
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~ ~5 ~-5 ~6 ~-5 minecraft:air
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~6 ~ ~4 ~-6 ~6 ~-4 minecraft:air
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~4 ~ ~6 ~-4 ~6 ~-6 minecraft:air
# summon flag if adventure mode
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 1 run setblock ~ ~ ~ minecraft:red_banner{}
# remove red spawn egg
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] run clear @a minecraft:pig_spawn_egg
# remove flag placer tag
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] run tag @a[team=Red] remove flagplacer
# forceload at base
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run forceload add ~ ~
# remove effects from red
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] run effect clear @a[team=Red]
# get Y cord of red flag
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s store result score @s flagY run data get entity @s Pos[1]

# BLUE TEAM
# tag blue team silver fish
execute as @e[type=minecraft:marker,tag=blue,tag=flag] run tag @s add blueflag_setup
# these commands if flags are too close to each other (unless its auto random placing flags)
execute unless score $RDM_flag BCTF_setup matches 1 if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..65,tag=redbase] run give @a[gamemode=!creative,tag=flagplacer,team=Blue] minecraft:squid_spawn_egg[minecraft:custom_name={color:"blue",italic:0b,text:"Blue Flag"},minecraft:custom_model_data={floats:[1.0f]},minecraft:entity_data={id:"minecraft:marker",Silent:1b,Tags:["flag","blue"]}] 1
execute unless score $RDM_flag BCTF_setup matches 1 if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..65,tag=redbase] run tellraw @a[tag=flagplacer,team=Blue] ["","\n",{text:"Your Flag must be atleast 60 blocks away from the enemy's flag!",color:"red",type:"text"},"\n"]
execute unless score $RDM_flag BCTF_setup matches 1 if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..65,tag=redbase] unless entity @a[tag=flagplacer] run tellraw @a[gamemode=creative] ["","\n",{text:"Flags must be atleast 60 blocks away from eachother!",color:"red",type:"text"},"\n"]
execute unless score $RDM_flag BCTF_setup matches 1 if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..65,tag=redbase] run kill @s
# these commands if flag is placed below y=7
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if entity @s[y=-64,dy=6] run give @a[gamemode=!creative,tag=flagplacer,team=Blue] minecraft:squid_spawn_egg[minecraft:custom_name={color:"blue",italic:0b,text:"Blue Flag"},minecraft:custom_model_data={floats:[1.0f]},minecraft:entity_data={id:"minecraft:marker",Silent:1b,Tags:["flag","blue"]}] 1
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if entity @s[y=-64,dy=6] run tellraw @a[tag=flagplacer,team=Blue] ["","\n",{text:"Flag must be placed above Y=-58 Cords.",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if entity @s[y=-64,dy=6] unless entity @a[tag=flagplacer] run tellraw @a[gamemode=creative] ["","\n",{text:"Flag must be placed above Y=-58 Cords.",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if entity @s[y=-64,dy=6] run kill @s
# these commands if flag is placed in water
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if block ~ ~ ~ minecraft:water run give @a[gamemode=!creative,tag=flagplacer,team=Blue] minecraft:squid_spawn_egg[minecraft:custom_name={color:"blue",italic:0b,text:"Blue Flag"},minecraft:custom_model_data={floats:[1.0f]},minecraft:entity_data={id:"minecraft:marker",Silent:1b,Tags:["flag","blue"]}] 1
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if block ~ ~ ~ minecraft:water run tellraw @a[tag=flagplacer,team=Blue] ["","\n",{text:"Flag can't be placed in water.",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if block ~ ~ ~ minecraft:water unless entity @a[tag=flagplacer] run tellraw @a[gamemode=creative] ["","\n",{text:"Flag can't be placed in water.",color:"red",type:"text"},"\n"]
execute if score $adventure_on BCTF_setup matches 0 as @e[type=minecraft:marker,tag=blueflag_setup] at @s if block ~ ~ ~ minecraft:water run kill @s

# summon area effect cloud on marker
execute as @e[type=minecraft:marker,tag=blueflag_setup] at @s run summon minecraft:area_effect_cloud ~ ~.25 ~ {Duration:2147483647,Tags:["bluebase","base"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}

# if marker is there tell everyone flag has been set
execute if entity @e[type=minecraft:marker,tag=blueflag_setup] run tellraw @a ["",{text:"\n",type:"text"},{text:"Blue Flag ",color:"blue",type:"text"},{text:"has been placed.",color:"gray",type:"text"},{text:"\n",type:"text"}]
execute as @e[type=minecraft:marker,tag=blueflag_setup] at @s run forceload add ~ ~
# play sound when fish is alive
execute as @e[type=minecraft:marker,tag=blueflag_setup] at @a run playsound minecraft:item.armor.equip_leather master @a ~ ~ ~ 1 0
# kill marker
execute as @e[type=minecraft:marker,tag=blueflag_setup] run kill @s


# PRE BUILT BASE SYSTEM
execute if score $bases_on BCTF_setup matches 1 as @e[type=minecraft:area_effect_cloud,tag=bluebase,tag=!adjusted] at @s run function ctf_bobe:pregame/setups/prebuilt_bases/blue
#############################


# if survival mode game put bedrock under flag
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~-1 ~5 ~-5 ~-1 ~-5 minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~6 ~-1 ~4 ~-6 ~-1 ~-4 minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~4 ~-1 ~6 ~-4 ~-1 ~-6 minecraft:bedrock

# spawn box
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run fill ~1 ~-1 ~1 ~-1 ~-4 ~-1 minecraft:bedrock hollow

# clears blocks above/around the flag
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~ ~5 ~-5 ~6 ~-5 minecraft:air
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~6 ~ ~4 ~-6 ~6 ~-4 minecraft:air
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~4 ~ ~6 ~-4 ~6 ~-6 minecraft:air
# summon flag if adventure mode
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 1 run setblock ~ ~ ~ minecraft:blue_banner{}
# remove blue spawn egg
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] run clear @a minecraft:squid_spawn_egg
# remove flag placer tag
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] run tag @a[team=Blue] remove flagplacer
# forceload at base
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] run forceload add ~ ~
# remove effects from blue
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] run effect clear @a[team=Blue]
# get Y cord of blue flag
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s store result score @s flagY run data get entity @s Pos[1]


# go to next setup
execute if entity @e[type=minecraft:area_effect_cloud,tag=redbase] if entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run scoreboard players set @a[tag=CTF_host] BCTF_setup 35
