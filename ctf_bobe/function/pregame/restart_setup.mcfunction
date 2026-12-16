
# begining message
tellraw @s ["\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"]
tellraw @a ["",{text:"\n",type:"text"},{text:"\n",type:"text"},{text:"\n",type:"text"},{text:"\n",type:"text"},{text:"\n",type:"text"},{selector:"@a[tag=CTF_host]",type:"selector"},{text:" has restarted the setup process OR was idle whilst setting up.",color:"gray",type:"text"},{text:"\n",type:"text"}]
execute unless score $activegame BCTF_setup matches 1 run tellraw @s ["",{text:"\n",type:"text"},{text:"To start a CTF game type... ",color:"gold",type:"text"},{text:"/function prepare:game",italic:1b,color:"gray",click_event:{action:"suggest_command",command:"/function prepare:game"},hover_event:{action:"show_text",value:[{text:"click",italic:1b,color:"gray",type:"text"}]},type:"text"},{text:"\n",type:"text"}]

# reset world border
execute at @s run worldborder set 6000000

# remove all from their teams
team leave @a

# turn name plates back on
team modify Blue nametagVisibility always
team modify Red nametagVisibility always

# drop items on death
gamerule keepInventory false

# Turn advancements back on
gamerule announceAdvancements true

# turn day/night cycle back on
gamerule doDaylightCycle true

# turn fall damage back on
gamerule fallDamage true

# remove all ctf items from players inventory
clear @a #minecraft:all[minecraft:custom_data~{ctf:"game"}]


# remove any bedrock or flags that were placed from the flag
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run setblock ~ ~ ~ minecraft:air
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run fill ~1 ~-1 ~1 ~-1 ~-4 ~-1 minecraft:gravel replace minecraft:bedrock
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s if score $adventure_on BCTF_setup matches 0 run fill ~5 ~-1 ~5 ~-5 ~-1 ~-5 minecraft:gravel
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s if score $adventure_on BCTF_setup matches 0 run fill ~6 ~-1 ~4 ~-6 ~-1 ~-4 minecraft:gravel
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s if score $adventure_on BCTF_setup matches 0 run fill ~4 ~-1 ~6 ~-4 ~-1 ~-6 minecraft:gravel
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run kill @e[type=minecraft:item,distance=..2]

# reset adventure mode on
scoreboard players set $adventure_on BCTF_setup 0

# kill base area cloud effects
kill @e[type=minecraft:area_effect_cloud,tag=base]

# remove these boss bars if they exsist
bossbar remove minecraft:redflagreset
bossbar remove minecraft:blueflagreset

# reset this if it matters
scoreboard players reset $graceon
scoreboard players reset $gracetimer

# reset give compass score
scoreboard players reset $givecompass

# remove forceloaded chunks
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run forceload remove ~ ~

# kill game skeles
kill @e[type=minecraft:skeleton,team=!]

# turn off grace_pregame
scoreboard players set $graceon_pregame BCTF_setup 0

# reset keep items score
scoreboard players reset $keep_items BCTF_setup

# reset give chest
scoreboard players set $give_chest BCTF_setup 0

# disable trigger to kill self
scoreboard players reset @a KillYourself

# remove flag placer tag from anyone who has it
tag @a[tag=flagplacer] remove flagplacer

# clear players inventory of these spawn eggs
clear @a minecraft:pig_spawn_egg
clear @a minecraft:squid_spawn_egg

# respawn points remove loaded chunks and kill
execute as @e[type=minecraft:armor_stand,tag=RedSpawnPoint] at @s run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:20,Tags:["Rspawnpoint_cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
execute as @e[type=minecraft:armor_stand,tag=BlueSpawnPoint] at @s run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:20,Tags:["Bspawnpoint_cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
kill @e[type=minecraft:armor_stand,tag=RedSpawnPoint]
kill @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]
execute as @e[type=minecraft:area_effect_cloud,tag=Rspawnpoint_cleanup] at @s run forceload remove ~ ~
execute as @e[type=minecraft:area_effect_cloud,tag=Bspawnpoint_cleanup] at @s run forceload remove ~ ~


# remove forceloaded mine chunks
execute as @e[type=minecraft:armor_stand,tag=mine] at @s run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:20,Tags:["cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
kill @e[type=minecraft:armor_stand,tag=mine]
execute as @e[type=minecraft:area_effect_cloud,tag=cleanup] at @s run forceload remove ~ ~

# set these so the items display as 0 when looking at the item menu
scoreboard players set $leather_armour ctf_items 0
scoreboard players set $iron_armour ctf_items 0
scoreboard players set $diamond_armour ctf_items 0
scoreboard players set $wood_sword ctf_items 0
scoreboard players set $stone_sword ctf_items 0
scoreboard players set $iron_sword ctf_items 0
scoreboard players set $diamond_sword ctf_items 0
scoreboard players set $netherite_sword ctf_items 0
scoreboard players set $unbreaking_bow ctf_items 0
scoreboard players set $infinity_bow ctf_items 0
scoreboard players set $punch_bow ctf_items 0
scoreboard players set $arrows ctf_items 0
scoreboard players set $pickaxe ctf_items 0
scoreboard players set $axe ctf_items 0
scoreboard players set $shovel ctf_items 0
scoreboard players set $shield ctf_items 0
scoreboard players set $end_chest ctf_items 0
scoreboard players set $swordsmen ctf_items 0
scoreboard players set $bowmen ctf_items 0
scoreboard players set $sentry ctf_items 0
scoreboard players set $landmine ctf_items 0
scoreboard players set $tnt ctf_items 0
scoreboard players set $grenade ctf_items 0
scoreboard players set $bread ctf_items 0
scoreboard players set $chicken ctf_items 0
scoreboard players set $steak ctf_items 0
scoreboard players set $ender_pearl ctf_items 0
scoreboard players set $giving_items ctf_items 0

scoreboard players set $cap_landmine ctf_items 0
scoreboard players set $cap_tnt ctf_items 0
scoreboard players set $cap_grenade ctf_items 0

#clear all effects
effect clear @a

# reset RDM flag place
scoreboard players reset $RDM_flag BCTF_setup

# remove host tag from idle host
scoreboard players reset @a[tag=CTF_host] BCTF_setup

# remove host tag from idle host
tag @a[tag=CTF_host] remove CTF_host

# kill armour stand that was in the center
kill @e[type=minecraft:armor_stand,tag=hostpos]

# reset pre build bases score
scoreboard players reset $bases_on BCTF_setup
scoreboard players set $prebuilt_base_blue_ID BCTF_setup 0
scoreboard players set $prebuilt_base_red_ID BCTF_setup 0

bossbar remove flagplace

gamerule sendCommandFeedback true

# kill respawn point markers (for specific respawn points)
kill @e[type=minecraft:marker,tag=bluespawn_point]
kill @e[type=minecraft:marker,tag=redspawn_point]

#kill early spawning respawn points
kill @e[type=minecraft:armor_stand,tag=RedSpawnPoint]
kill @e[type=minecraft:armor_stand,tag=BlueSpawnPoint]

scoreboard players reset $spawnpoints_set BCTF_setup
