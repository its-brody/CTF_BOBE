# order scoreboard objective reset
scoreboard players reset * killsorter

tellraw @a ["",{text:"\n",type:"text"},{text:"  CTF by _BOBE",color:"gray",type:"text"},{text:"",color:"gray",type:"text"},{text:"\n",type:"text"},{text:"\n",type:"text"},{text:"     ",type:"text"},{text:"Discord",color:"#5DB1E5",click_event:{action:"open_url",url:"https://discord.gg/VHZtBFGWh4"},hover_event:{action:"show_text",value:[{text:"'Discord Server'",italic:1b,color:"#81B1CF",type:"text"},{text:"\n",type:"text"},{text:" Join for community events!",color:"gray",type:"text"}]},type:"text"},{text:"\n",type:"text"},{text:"Planet Minecraft",color:"dark_green",click_event:{action:"open_url",url:"https://www.planetminecraft.com/member/_bobe/"},hover_event:{action:"show_text",value:[{text:"PMC Page with other projects on it.",italic:1b,color:"#7B9C77",type:"text"}]},type:"text"},{text:"\n",type:"text"},{text:"Youtube Channel",color:"red",click_event:{action:"open_url",url:"https://www.youtube.com/channel/UClJirPjBURxvHsCiHVHIbKw"},hover_event:{action:"show_text",value:[{text:"'Youtube Channel'",italic:1b,color:"#B08382",type:"text"}]},type:"text"}]


# reset world border
worldborder set 6000000

# turn players into correct gamemode (mainly if they are near the flag they would be in adventure)
execute if score $adventure_on BCTF_setup matches 0 run gamemode survival @a[gamemode=!creative,gamemode=!spectator,team=!]
execute if score $adventure_on BCTF_setup matches 1 run gamemode adventure @a[gamemode=!creative,gamemode=!spectator,team=!]

# remove all from their teams
team leave @a

# turn name plates back on
team modify Blue nametagVisibility always
team modify Red nametagVisibility always

# drop items on death
gamerule keepInventory false

# turn day/night cycle back on
gamerule doDaylightCycle true

# Turn advancements back on
gamerule announceAdvancements true

# turn normal respawn on
gamerule doImmediateRespawn false

# turn fall damage on
gamerule fallDamage true

# turn mon spawning back on
gamerule doMobSpawning true

# turn phantom spawning thing on insomnia
gamerule doInsomnia true

# turn off locator bar
gamerule locatorBar false

# turn on advancements
gamerule announceAdvancements true


# clear players inventory of these spawn eggs
clear @a minecraft:pig_spawn_egg
clear @a minecraft:squid_spawn_egg

# remove any bedrock or flags that were placed from the flag
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run setblock ~ ~ ~ minecraft:air
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~-1 ~5 ~-5 ~-1 ~-5 minecraft:red_terracotta replace minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~-1 ~5 ~-5 ~-1 ~-5 minecraft:blue_terracotta replace minecraft:bedrock

execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~6 ~-1 ~4 ~-6 ~-1 ~-4 minecraft:red_terracotta replace minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~6 ~-1 ~4 ~-6 ~-1 ~-4 minecraft:blue_terracotta replace minecraft:bedrock

execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~4 ~-1 ~6 ~-4 ~-1 ~-6 minecraft:red_terracotta replace minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $adventure_on BCTF_setup matches 0 run fill ~4 ~-1 ~6 ~-4 ~-1 ~-6 minecraft:blue_terracotta replace minecraft:bedrock

execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run fill ~1 ~-1 ~1 ~-1 ~-4 ~-1 minecraft:red_terracotta replace minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run fill ~1 ~-1 ~1 ~-1 ~-4 ~-1 minecraft:blue_terracotta replace minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run kill @e[type=minecraft:item,distance=..2]

# remove forceloaded chunks
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run forceload remove ~ ~

# kill base area cloud effects
kill @e[type=minecraft:area_effect_cloud,tag=base]
# kill base flag armour stand
kill @e[type=minecraft:armor_stand,tag=Rbase_flag]
kill @e[type=minecraft:armor_stand,tag=Bbase_flag]

# remove these boss bars if they exsist
bossbar remove minecraft:redflagreset
bossbar remove minecraft:blueflagreset
bossbar remove minecraft:grace
bossbar remove minecraft:red_stalemate
bossbar remove minecraft:blue_stalemate

bossbar remove flagplace

# reset waypoint transmit range for locator bar player waypoints
execute as @a run attribute @s minecraft:waypoint_transmit_range base reset

# reset all of these
scoreboard players reset $graceon
scoreboard players reset $gracetimer
scoreboard players reset $givecompass
scoreboard players reset $flag_setup
scoreboard players reset $initiate
scoreboard players reset $activegame
scoreboard players reset $redflagdropped
scoreboard players reset $blueflagdropped
scoreboard players reset kys_cooldown
scoreboard players reset killsorter
scoreboard players reset $keep_items
scoreboard players reset * DropFlag
scoreboard players reset * Give_Compass
scoreboard players set $bannedtotal ctf_item_bans 0

# stale mate timers
scoreboard players reset $stalemate_dmg_both BCTF_setup
scoreboard players reset $the_stalemate_ender BCTF_setup

# remove has flag tags
tag @a remove HasRedFlag
tag @a remove HasBlueFlag
tag @a remove Bflag_helmet
tag @a remove Rflag_helmet

tag @a remove just_dropped_flag

# reset players buff/nerf attributes
execute as @a[tag=nerf] run attribute @s minecraft:max_health base set 20
execute as @a[tag=buff] run attribute @s minecraft:max_health base set 20
# remove buff/nerf tag
tag @a remove nerf
tag @a remove buff

# kill armour stands
kill @e[type=minecraft:armor_stand,tag=DroppedRedFlag]
kill @e[type=minecraft:armor_stand,tag=DroppedBlueFlag]

# remove host tag
tag @a[tag=CTF_host] remove CTF_host

# remove forceloaded mine chunks
execute as @e[type=minecraft:armor_stand,tag=mine] at @s run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:20,Tags:["cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
kill @e[type=minecraft:armor_stand,tag=mine]
execute as @e[type=minecraft:area_effect_cloud,tag=cleanup] at @s run forceload remove ~ ~

# kill game skeles
kill @e[type=minecraft:skeleton,team=!]

# turn off grace_pregame
scoreboard players set $graceon_pregame BCTF_setup 0

# reset give chest
scoreboard players set $give_chest BCTF_setup 0

# remove objective from sidebar
#scoreboard objectives setdisplay sidebar

# remove all ctf items from players inventory
clear @a #minecraft:all[minecraft:custom_data~{ctf:"game"}]

# reset drop flag timer
scoreboard players reset $blueflagdroptimer BCTF_setup
scoreboard players reset $redflagdroptimer BCTF_setup

# disable trigger to kill self
scoreboard players reset @a KillYourself
scoreboard players reset * kys_cooldown

# remove tags
tag @a remove flagplacer
tag @a remove HasRedFlag
tag @a remove HasBlueFlag
tag @a remove BlueCappedFlag
tag @a remove RedCappedFlag

# set to 0 (when enemy caps you get replenished)
scoreboard players set $cap_landmine ctf_items 0
scoreboard players set $cap_tnt ctf_items 0
scoreboard players set $cap_grenade ctf_items 0
scoreboard players set $cap_decoy ctf_items 0

# turn off bridge egg detector
scoreboard players set bridge_eggs_on BCTF_setup 0

# turn off stalemate
function ctf_bobe:stalemate/stalemate_over

# respawn points remove loaded chunks and kill
execute as @e[type=minecraft:armor_stand,tag=RedSpawnPoint] at @s run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:20,Tags:["Rspawnpoint_cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
execute as @e[type=minecraft:armor_stand,tag=BlueSpawnPoint] at @s run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:20,Tags:["Bspawnpoint_cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
kill @e[type=minecraft:armor_stand,tag=RedSpawnPoint]
kill @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=Rspawnpoint_cleanup] at @s run forceload remove ~ ~
execute as @e[type=minecraft:area_effect_cloud,tag=Bspawnpoint_cleanup] at @s run forceload remove ~ ~

#clear all effects
effect clear @a

# reset players respawn timer score
scoreboard players reset @a respawn_timer

# effects given to players
effect give @a minecraft:regeneration 20 175 true
effect give @a minecraft:saturation 60 175 true
effect give @a minecraft:absorption 120 3 true

# reset RDM flag place
scoreboard players reset $RDM_flag BCTF_setup

# reset adventure mode on
scoreboard players set $adventure_on BCTF_setup 0

# remove forceload on middle of bordered world
execute as @e[type=minecraft:armor_stand,tag=hostpos] at @s run forceload remove ~ ~
# kill armour stand that was in the center
kill @e[type=minecraft:armor_stand,tag=hostpos]

# reset pre build bases score
scoreboard players reset $bases_on BCTF_setup
scoreboard players set $prebuilt_base_blue_ID BCTF_setup 0
scoreboard players set $prebuilt_base_red_ID BCTF_setup 0

# kill respawn point markers (for specific respawn points)
kill @e[type=minecraft:marker,tag=bluespawn_point]
kill @e[type=minecraft:marker,tag=redspawn_point]

scoreboard players reset $spawnpoints_set BCTF_setup

scoreboard players reset @a cap_warning
tag @a remove cap_msg_delay
