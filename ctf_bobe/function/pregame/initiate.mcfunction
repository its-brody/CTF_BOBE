
execute if score $give_chest BCTF_setup matches 1 run tag @r[team=Red] add redchest
execute if score $give_chest BCTF_setup matches 1 run tag @r[team=Blue] add bluechest

# give building chest to players with chest tag
give @a[tag=redchest] minecraft:chest[minecraft:custom_name={color:"red",text:"Red Building Materials"},minecraft:container=[{slot:0,item:{id:"minecraft:chest",components:{"minecraft:item_name":{color:"red",text:"Building Blocks"},"minecraft:container":[{slot:0,item:{id:"minecraft:oak_log",count:64}},{slot:1,item:{id:"minecraft:oak_log",count:64}},{slot:2,item:{id:"minecraft:oak_log",count:64}},{slot:3,item:{id:"minecraft:red_concrete",count:64}},{slot:4,item:{id:"minecraft:red_concrete",count:64}},{slot:5,item:{id:"minecraft:red_concrete",count:64}},{slot:6,item:{id:"minecraft:red_concrete",count:64}},{slot:7,item:{id:"minecraft:red_concrete",count:64}},{slot:8,item:{id:"minecraft:red_concrete",count:64}},{slot:9,item:{id:"minecraft:red_concrete",count:64}},{slot:10,item:{id:"minecraft:red_concrete",count:64}},{slot:11,item:{id:"minecraft:red_concrete",count:64}},{slot:12,item:{id:"minecraft:red_concrete",count:64}},{slot:13,item:{id:"minecraft:red_concrete",count:64}},{slot:14,item:{id:"minecraft:red_concrete",count:64}},{slot:15,item:{id:"minecraft:red_concrete",count:64}},{slot:16,item:{id:"minecraft:red_concrete",count:64}},{slot:17,item:{id:"minecraft:red_concrete",count:64}},{slot:18,item:{id:"minecraft:red_concrete",count:64}},{slot:19,item:{id:"minecraft:red_concrete",count:64}},{slot:20,item:{id:"minecraft:red_concrete",count:64}},{slot:21,item:{id:"minecraft:red_concrete",count:64}},{slot:22,item:{id:"minecraft:red_concrete",count:64}},{slot:23,item:{id:"minecraft:red_concrete",count:64}},{slot:24,item:{id:"minecraft:red_concrete",count:64}},{slot:25,item:{id:"minecraft:red_concrete",count:64}},{slot:26,item:{id:"minecraft:red_concrete",count:64}}]},count:1}},{slot:1,item:{id:"minecraft:crimson_stem",count:64}},{slot:2,item:{id:"minecraft:crimson_stem",count:64}},{slot:3,item:{id:"minecraft:crimson_stem",count:64}},{slot:4,item:{id:"minecraft:crimson_stem",count:64}},{slot:5,item:{id:"minecraft:crimson_stem",count:64}},{slot:6,item:{id:"minecraft:crimson_stem",count:64}},{slot:7,item:{id:"minecraft:crimson_stem",count:64}},{slot:8,item:{id:"minecraft:crimson_stem",count:64}},{slot:9,item:{id:"minecraft:cobblestone",count:64}},{slot:10,item:{id:"minecraft:cobblestone",count:64}},{slot:11,item:{id:"minecraft:cobblestone",count:64}},{slot:12,item:{id:"minecraft:cobblestone",count:64}},{slot:13,item:{id:"minecraft:dirt",count:64}},{slot:14,item:{id:"minecraft:dirt",count:64}},{slot:15,item:{id:"minecraft:sand",count:64}},{slot:16,item:{id:"minecraft:torch",count:64}},{slot:17,item:{id:"minecraft:torch",count:64}},{slot:18,item:{id:"minecraft:cobblestone",count:64}},{slot:19,item:{id:"minecraft:cobblestone",count:64}},{slot:20,item:{id:"minecraft:cobblestone",count:64}},{slot:21,item:{id:"minecraft:cobblestone",count:64}},{slot:22,item:{id:"minecraft:dirt",count:64}},{slot:23,item:{id:"minecraft:dirt",count:64}},{slot:24,item:{id:"minecraft:sand",count:64}},{slot:25,item:{id:"minecraft:torch",count:64}},{slot:26,item:{id:"minecraft:torch",count:64}}]] 1
give @a[tag=bluechest] minecraft:chest[minecraft:custom_name={color:"blue",text:"Blue Building Materials"},minecraft:container=[{slot:0,item:{id:"minecraft:chest",components:{"minecraft:item_name":{color:"blue",text:"Building Blocks"},"minecraft:container":[{slot:0,item:{id:"minecraft:oak_log",count:64}},{slot:1,item:{id:"minecraft:oak_log",count:64}},{slot:2,item:{id:"minecraft:oak_log",count:64}},{slot:3,item:{id:"minecraft:blue_concrete",count:64}},{slot:4,item:{id:"minecraft:blue_concrete",count:64}},{slot:5,item:{id:"minecraft:blue_concrete",count:64}},{slot:6,item:{id:"minecraft:blue_concrete",count:64}},{slot:7,item:{id:"minecraft:blue_concrete",count:64}},{slot:8,item:{id:"minecraft:blue_concrete",count:64}},{slot:9,item:{id:"minecraft:blue_concrete",count:64}},{slot:10,item:{id:"minecraft:blue_concrete",count:64}},{slot:11,item:{id:"minecraft:blue_concrete",count:64}},{slot:12,item:{id:"minecraft:blue_concrete",count:64}},{slot:13,item:{id:"minecraft:blue_concrete",count:64}},{slot:14,item:{id:"minecraft:blue_concrete",count:64}},{slot:15,item:{id:"minecraft:blue_concrete",count:64}},{slot:16,item:{id:"minecraft:blue_concrete",count:64}},{slot:17,item:{id:"minecraft:blue_concrete",count:64}},{slot:18,item:{id:"minecraft:blue_concrete",count:64}},{slot:19,item:{id:"minecraft:blue_concrete",count:64}},{slot:20,item:{id:"minecraft:blue_concrete",count:64}},{slot:21,item:{id:"minecraft:blue_concrete",count:64}},{slot:22,item:{id:"minecraft:blue_concrete",count:64}},{slot:23,item:{id:"minecraft:blue_concrete",count:64}},{slot:24,item:{id:"minecraft:blue_concrete",count:64}},{slot:25,item:{id:"minecraft:blue_concrete",count:64}},{slot:26,item:{id:"minecraft:blue_concrete",count:64}}]},count:1}},{slot:1,item:{id:"minecraft:warped_stem",count:64}},{slot:2,item:{id:"minecraft:warped_stem",count:64}},{slot:3,item:{id:"minecraft:warped_stem",count:64}},{slot:4,item:{id:"minecraft:warped_stem",count:64}},{slot:5,item:{id:"minecraft:warped_stem",count:64}},{slot:6,item:{id:"minecraft:warped_stem",count:64}},{slot:7,item:{id:"minecraft:warped_stem",count:64}},{slot:8,item:{id:"minecraft:warped_stem",count:64}},{slot:9,item:{id:"minecraft:cobblestone",count:64}},{slot:10,item:{id:"minecraft:cobblestone",count:64}},{slot:11,item:{id:"minecraft:cobblestone",count:64}},{slot:12,item:{id:"minecraft:cobblestone",count:64}},{slot:13,item:{id:"minecraft:dirt",count:64}},{slot:14,item:{id:"minecraft:dirt",count:64}},{slot:15,item:{id:"minecraft:sand",count:64}},{slot:16,item:{id:"minecraft:torch",count:64}},{slot:17,item:{id:"minecraft:torch",count:64}},{slot:18,item:{id:"minecraft:cobblestone",count:64}},{slot:19,item:{id:"minecraft:cobblestone",count:64}},{slot:20,item:{id:"minecraft:cobblestone",count:64}},{slot:21,item:{id:"minecraft:cobblestone",count:64}},{slot:22,item:{id:"minecraft:dirt",count:64}},{slot:23,item:{id:"minecraft:dirt",count:64}},{slot:24,item:{id:"minecraft:sand",count:64}},{slot:25,item:{id:"minecraft:torch",count:64}},{slot:26,item:{id:"minecraft:torch",count:64}}]] 1
execute if entity @a[tag=redchest] run tellraw @a[team=Red] ["",{text:"\n",type:"text"},{text:"1 ",bold:1b,obfuscated:1b,color:"gold",type:"text"},{selector:"@a[tag=redchest]",bold:1b,type:"selector"},{text:" has been given a chest full of building materials.",color:"gray",type:"text"},{text:"\n",type:"text"}]
execute if entity @a[tag=bluechest] run tellraw @a[team=Blue] ["",{text:"\n",type:"text"},{text:"1 ",bold:1b,obfuscated:1b,color:"gold",type:"text"},{selector:"@a[tag=bluechest]",bold:1b,type:"selector"},{text:" has been given a chest full of building materials.",color:"gray",type:"text"},{text:"\n",type:"text"}]
effect give @a[tag=redchest] minecraft:glowing 10
effect give @a[tag=bluechest] minecraft:glowing 10
tag @a remove redchest
tag @a remove bluechest
scoreboard players reset $give_chest BCTF_setup
# put team helmet on everyone
function loadout:helmet/replace_helm

#turn everyone into survival mode
execute if score $adventure_on BCTF_setup matches 0 run gamemode survival @a[team=!]
execute if score $adventure_on BCTF_setup matches 1 run gamemode adventure @a[team=!]

# turn off grace_pregame
scoreboard players set $graceon_pregame BCTF_setup 0

# reset everyone setup score
scoreboard players reset @a BCTF_setup

# remove host setup Tag
tag @a[tag=CTF_host] remove CTF_host

# set initiate score to 1
scoreboard players set $initiate BCTF_setup 1

# setting up respawn system
# respawn armour stand points [UNLESS specific spawn points were set]
execute if score $specificspawn_on BCTF_setup matches 0 as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run summon minecraft:armor_stand ~ ~ ~ {Invulnerable:1b,Small:1b,Marker:1b,Invisible:1b,Tags:["RedSpawnPoint","SpawnPoints"],DisabledSlots:63}
execute if score $specificspawn_on BCTF_setup matches 0 as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run summon minecraft:armor_stand ~ ~ ~ {Invulnerable:1b,Small:1b,Marker:1b,Invisible:1b,Tags:["BlueSpawnPoint","SpawnPoints"],DisabledSlots:63}
# first spots they respawn at
execute if score $specificspawn_on BCTF_setup matches 0 as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run spreadplayers ~ ~ 0 25 false @e[type=minecraft:armor_stand,tag=RedSpawnPoint]
execute if score $specificspawn_on BCTF_setup matches 0 as @e[type=minecraft:armor_stand,tag=RedSpawnPoint] at @s run forceload add ~ ~
execute if score $specificspawn_on BCTF_setup matches 0 as @e[type=minecraft:armor_stand,tag=RedSpawnPoint] at @s run spawnpoint @a[team=Red] ~ ~ ~
execute if score $specificspawn_on BCTF_setup matches 0 as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run spreadplayers ~ ~ 0 25 false @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute if score $specificspawn_on BCTF_setup matches 0 as @e[type=minecraft:armor_stand,tag=BlueSpawnPoint] at @s run forceload add ~ ~
execute if score $specificspawn_on BCTF_setup matches 0 as @e[type=minecraft:armor_stand,tag=BlueSpawnPoint] at @s run spawnpoint @a[team=Blue] ~ ~ ~



# if grace has a score of 1 make a bossbar
execute if score $graceon BCTF_setup matches 1 run bossbar add grace "Game Starts in..."
execute if score $graceon BCTF_setup matches 1 run bossbar set grace players @a
execute if score $graceon BCTF_setup matches 1 run bossbar set grace visible true
execute if score $graceon BCTF_setup matches 1 run bossbar set grace color white
execute if score $graceon BCTF_setup matches 1 store result bossbar grace max run scoreboard players get $gracetimer BCTF_setup
# if grace is on and timer is on then send a title telling everyone to prepar
execute if score $graceon BCTF_setup matches 1 run title @a title " "
execute if score $graceon BCTF_setup matches 1 run title @a subtitle {text:"Prepare during this Grace Period",color:"gray",type:"text"}

# let players trigger this command
scoreboard players enable @a[team=!] KillYourself

# start game if there is no grace period
execute unless score $graceon BCTF_setup matches 1 run function ctf_bobe:startgame

# Turn advancements back on
gamerule announceAdvancements true

# turn normal respawn off
gamerule doImmediateRespawn true

# turn phantom spawning thing off insomnia
gamerule doInsomnia false

# turn off advancements
gamerule announceAdvancements false

# remove everyones extra speed from finding a place to put their flag
effect clear @a[team=!]

# reset RDM flag place
scoreboard players reset $RDM_flag BCTF_setup

# reset pre build bases score
scoreboard players reset $bases_on BCTF_setup

# make sure no one has a score in this objective at start of game
scoreboard players reset decoy_placed_by_player



tag @a remove just_dropped_flag
