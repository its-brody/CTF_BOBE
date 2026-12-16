# keep this here before flag system, (makes it so players have to die with flag inorder to regain reset time)
execute as @a[scores={dropflag=1..}] run scoreboard players set @s dropflag_fail_safe 10

# if game is active run flag system
execute if score $activegame BCTF_setup matches 1 run function ctf_bobe:flag_system

# death count down timer (just incase player has flag after death)
execute as @a[scores={dropflag=1..}] run scoreboard players set @s dropflag_fail_safe 10
execute as @a[tag=HasBlueFlag,scores={dropflag_fail_safe=1..10},team=Red] run function ctf_bobe:red/fail_safe_ondeath/died
execute as @a[tag=HasRedFlag,scores={dropflag_fail_safe=1..10},team=Blue] run function ctf_bobe:blue/fail_safe_ondeath/died
execute as @a[scores={dropflag_fail_safe=1..10}] run scoreboard players remove @s dropflag_fail_safe 1


# if player has setup score 1 give them tag
execute as @a[gamemode=creative,scores={BCTF_setup=1000}] run tag @s add CTF_host
# run setup function if player a play is host
execute as @a[tag=CTF_host] run function ctf_bobe:pregame/setups/setup
# if someone is still setting up a game then hide command feed back
execute if entity @e[tag=CTF_host] run gamerule logAdminCommands false
execute unless entity @e[tag=CTF_host] run gamerule logAdminCommands true

# trigger function if its time to set up flags
execute if entity @a[tag=CTF_host] if score $flag_setup BCTF_setup matches 1 run function ctf_bobe:pregame/flag_setup



# repeat run bossbar function if grace is on and setup is over
execute if score $graceon BCTF_setup matches 1 if score $initiate BCTF_setup matches 1 run function ctf_bobe:pregame/gracetimer
# not realy sure what this command does...
#execute if score $graceon_pregame BCTF_setup matches 1 unless score $initiate BCTF_setup matches 1 run function ctf_bobe:pregame/grace_pregame


# if bases exsist then run near flag commands
execute if score $adventure_on BCTF_setup matches 0 if entity @e[type=minecraft:area_effect_cloud,tag=base] run function ctf_bobe:nearflag



# if game is on then show players there kill death scores
execute if score $activegame BCTF_setup matches 1 unless entity @e[type=minecraft:armor_stand,tag=DroppedRedFlag] as @a[team=Red] run title @s actionbar ["",{text:"RED TEAM    ",color:"red",type:"text"},{text:"Kills: ",color:"gray",type:"text"},{score:{name:"@s",objective:"gamekills"},color:"dark_red",type:"score"},"    ",{score:{name:"Red",objective:"caps"},color:"#FD8181",type:"score"},{text:" ⚐",color:"red",type:"text"},{text:"  ",color:"gray",type:"text"},{score:{name:"Blue",objective:"caps"},color:"#9494FF",type:"score"},{text:" ⚐",color:"blue",type:"text"}]
execute if score $activegame BCTF_setup matches 1 unless entity @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] as @a[team=Blue] run title @s actionbar ["",{text:"BLUE TEAM   ",color:"blue",type:"text"},{text:"Kills: ",color:"gray",type:"text"},{score:{name:"@s",objective:"gamekills"},color:"dark_red",type:"score"},"    ",{score:{name:"Red",objective:"caps"},color:"#FD8181",type:"score"},{text:" ⚐",color:"red",type:"text"},{text:"  ",color:"gray",type:"text"},{score:{name:"Blue",objective:"caps"},color:"#9494FF",type:"score"},{text:" ⚐",color:"blue",type:"text"}]
execute if score $activegame BCTF_setup matches 1 as @a[gamemode=spectator,team=] run title @s actionbar ["",{score:{name:"Red",objective:"caps"},color:"#FD8181",type:"score"},{text:" ⚐",color:"red",type:"text"},{text:"      ",color:"gray",type:"text"},{score:{name:"Blue",objective:"caps"},color:"#9494FF",type:"score"},{text:" ⚐",color:"blue",type:"text"}]



# RESPAWNING STUFF

# respawning during grace
execute as @a[scores={died=1..},team=!] if score $graceon BCTF_setup matches 1 run scoreboard players set @s respawn_timer 5
# respawn durring active game
execute as @a[scores={died=1..},team=!] if score $activegame BCTF_setup matches 1 run scoreboard players set @s respawn_timer 12
execute as @a[scores={respawn_timer=1..},team=Red] if score $sectimer BCTF_setup matches 10 run function ctf_bobe:red/red_player_respawn
execute as @a[scores={respawn_timer=1..},team=Blue] if score $sectimer BCTF_setup matches 10 run function ctf_bobe:blue/blue_player_respawn


# respawning when game ISNT active and it isn't grace period
execute as @a[scores={died=1..}] if score $activegame BCTF_setup matches 0 if score $graceon_pregame BCTF_setup matches 0 run scoreboard players set @s died 0
#death particle
execute as @a[scores={died=1..},team=!] at @s run particle minecraft:large_smoke ~ ~1 ~ .25 .25 .25 0.01 2

# set spawns to bases
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s if score $sectimer BCTF_setup matches 10 run spawnpoint @a[team=Red] ~ ~-3 ~
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s if score $sectimer BCTF_setup matches 10 run spawnpoint @a[team=Blue] ~ ~-3 ~



# reset any player who dies and doesnt have the flag
scoreboard players set @a[tag=!HasRedFlag,scores={dropflag=1..}] dropflag 0
scoreboard players set @a[tag=!HasBlueFlag,scores={dropflag=1..}] dropflag 0

# picked up flag delay timer
execute if score $flagdelaypickupBLUE BCTF_setup matches 1.. run scoreboard players remove $flagdelaypickupBLUE BCTF_setup 1
execute if score $flagdelaypickupRED BCTF_setup matches 1.. run scoreboard players remove $flagdelaypickupRED BCTF_setup 1



# players who log back in run a function to remove any tags they shouldn't have
execute as @a[tag=!CTF_host,scores={loggedout=1..}] at @s run function ctf_bobe:loggedoutplayers
# reset any players loggedout score when they die
scoreboard players reset @a[scores={loggedout=1..}] loggedout

# 5 minute timer
scoreboard players add $5minTimer BCTF_setup 1
# put team coloured helmet on players head (if players are able to drop items)
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 400 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 800 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 1200 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 1600 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 2000 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 2400 as @a[team=!] run function loadout:helmet/replace_helm
execute if score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 2800 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 3200 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 3600 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 4000 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 4400 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 4800 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 5200 as @a[team=!] run function loadout:helmet/replace_helm
execute unless score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 5600 as @a[team=!] run function loadout:helmet/replace_helm
execute if score $keep_items BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 6000 as @a[team=!] run function loadout:helmet/replace_helm
# remove stole leather from inventories AND add trims
execute if score $5minTimer BCTF_setup matches 6000.. as @a[team=!] run function loadout:stealing_leather
execute if score $5minTimer BCTF_setup matches 3000 as @a[team=!] run function loadout:team_trim
execute if score $5minTimer BCTF_setup matches 6000.. as @a[team=!] run function loadout:team_trim
execute if score $5minTimer BCTF_setup matches 6000.. run scoreboard players set $5minTimer BCTF_setup 0

#one second timer thats always going
scoreboard players add $sectimer BCTF_setup 1
execute if score $sectimer BCTF_setup matches 20.. run scoreboard players set $sectimer BCTF_setup 0

#10 second timer thats always going
scoreboard players add $10secTimer BCTF_setup 1
execute if score $10secTimer BCTF_setup matches 200.. run scoreboard players set $10secTimer BCTF_setup 0

#30 second timer thats always going
scoreboard players add $30secTimer BCTF_setup 1
execute if score $30secTimer BCTF_setup matches 600.. run scoreboard players set $30secTimer BCTF_setup 0


execute if score $10secTimer BCTF_setup matches 1 run function ctf_bobe:bossbar_max_fix



# place mines
execute if entity @e[type=minecraft:silverfish,tag=mine] run function ctf_bobe:mine_place
# mine system
execute if entity @e[type=minecraft:armor_stand,tag=mine] run function ctf_bobe:mine_system

# team skeletons remove burning from them
execute if score $sectimer BCTF_setup matches 1 run data merge entity @e[type=minecraft:skeleton,sort=random,limit=1,team=!,nbt=!{Fire:-1s}] {Fire:-20}

# clock for fireworks when flag is anywhere but its base
scoreboard players add $fireworkflag BCTF_setup 1
execute if score $fireworkflag BCTF_setup matches 300 run scoreboard players set $fireworkflag BCTF_setup 0

# killyourself system. has cooldown
execute as @a[scores={kys_cooldown=1..}] run scoreboard players remove @s kys_cooldown 1
execute as @a[scores={kys_cooldown=1}] if score $activegame BCTF_setup matches 1 run scoreboard players enable @a[team=!] KillYourself
execute as @a[scores={kys_cooldown=1}] if score $initiate BCTF_setup matches 1 run scoreboard players enable @a[team=!] KillYourself

execute as @a[scores={KillYourself=1..}] run scoreboard players set @s kys_cooldown 6000
execute as @a[scores={KillYourself=1..}] run scoreboard players add @s KillYourself 1
execute as @a[scores={KillYourself=2}] run tellraw @s {text:"You can use this command again in 5 minutes.",color:"light_purple",type:"text"}
execute as @a[scores={KillYourself=2}] run title @s title {text:"Dying in..",color:"gray",type:"text"}
execute as @a[scores={KillYourself=1}] run title @s subtitle {text:"10",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=20}] run title @s subtitle {text:"9",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=40}] run title @s subtitle {text:"8",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=60}] run title @s subtitle {text:"7",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=80}] run title @s subtitle {text:"6",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=100}] run title @s title {text:"Dying in..",color:"gray",type:"text"}
execute as @a[scores={KillYourself=100}] run title @s subtitle {text:"5",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=120}] run title @s subtitle {text:"4",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=140}] run title @s subtitle {text:"3",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=160}] run title @s subtitle {text:"2",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=180}] run title @s subtitle {text:"1",color:"#CEA44B",type:"text"}
execute as @a[scores={KillYourself=200}] run kill @s
execute as @a[scores={KillYourself=200}] run scoreboard players reset @s KillYourself


# help menu trigger
scoreboard players enable @a help
execute as @a[scores={help=1..}] run function ctf_bobe:help

# if compass's were given out then allow trigger for compass's (on 5min timer)
execute if score $activegame BCTF_setup matches 1 unless score $graceon BCTF_setup matches 1 if score $givecompass BCTF_setup matches 1 if score $5minTimer BCTF_setup matches 200 run scoreboard players enable @a Give_Compass
execute if score $activegame BCTF_setup matches 1 unless score $graceon BCTF_setup matches 1 as @a[scores={Give_Compass=1..}] run function ctf_bobe:pregame/give_trigger_compasses

# Bridge eggs system
execute if score bridge_eggs_on BCTF_setup matches 1 as @e[type=minecraft:egg,nbt={Item:{components:{"minecraft:custom_data":{bridge:1b}}}}] at @s unless entity @a[distance=..1.5] run fill ~.5 ~-2 ~.5 ~-.5 ~-2 ~-.5 minecraft:red_stained_glass replace minecraft:air
execute if score bridge_eggs_on BCTF_setup matches 1 as @e[type=minecraft:egg,nbt={Item:{components:{"minecraft:custom_data":{bridge:2b}}}}] at @s unless entity @a[distance=..1.5] run fill ~.5 ~-2 ~.5 ~-.5 ~-2 ~-.5 minecraft:blue_stained_glass replace minecraft:air
execute if score bridge_eggs_on BCTF_setup matches 1 as @e[type=minecraft:egg,nbt={Item:{components:{"minecraft:custom_data":{ctf:"game"}}}}] at @s unless entity @a[distance=..1.5] run playsound minecraft:block.glass.place master @a ~ ~ ~ 0.5 1.5


# NEW GRENADE SYSTEM
function sp:main


# ppl with nerf tag have less health
execute if score $activegame BCTF_setup matches 1 if score $sectimer BCTF_setup matches 10 as @a[tag=nerf] run attribute @s minecraft:max_health base set 14

# ppl with buff tag have more health
execute if score $activegame BCTF_setup matches 1 if score $sectimer BCTF_setup matches 10 as @a[tag=buff] run attribute @s minecraft:max_health base set 26


# track your own flag
execute if entity @e[type=minecraft:armor_stand,tag=DroppedRedFlag] run function ctf_bobe:red/track_flag/cords_redflag
execute if entity @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] run function ctf_bobe:blue/track_flag/cords_blueflag


# if BANNED items is on AND the game is running then run these commands. (once every 10 seconds)
execute if score $10secTimer BCTF_setup matches 1 if score $bannedtotal ctf_item_bans matches 1.. if score $activegame BCTF_setup matches 1 run function itemban:clear_banned_items/remove
execute if score $10secTimer BCTF_setup matches 1 if score $bannedtotal ctf_item_bans matches 1.. if score $graceon BCTF_setup matches 1 run function itemban:clear_banned_items/remove


# STALEMATES (the reset speed is more of a 'tell' on how large the game is)
execute if score $flag_reset_speed BCTF_setup matches 1 run function ctf_bobe:stalemate/trigger_timer/1
execute if score $flag_reset_speed BCTF_setup matches 2 run function ctf_bobe:stalemate/trigger_timer/2
execute if score $flag_reset_speed BCTF_setup matches 3 run function ctf_bobe:stalemate/trigger_timer/3
execute if score $flag_reset_speed BCTF_setup matches 4 run function ctf_bobe:stalemate/trigger_timer/4
execute if score $flag_reset_speed BCTF_setup matches 5 run function ctf_bobe:stalemate/trigger_timer/5


# force them to drop the flag if they tp and have it
execute as @a[scores={TP_2_Base=1..},team=!] run scoreboard players set @s dropflag 1
# when grace period ends in survival mode allow players to tp back to their base
execute if entity @a[scores={TP_2_Base=1..}] run schedule function ctf_bobe:tp2base 10t append


# reset players when there aren't any active games
execute unless entity @a[tag=CTF_host] unless score $initiate BCTF_setup matches 1 unless score $activegame BCTF_setup matches 1 as @a[team=Red] run function ctf_bobe:pregame/player_reset_no_active_game
execute unless entity @a[tag=CTF_host] unless score $initiate BCTF_setup matches 1 unless score $activegame BCTF_setup matches 1 as @a[team=Blue] run function ctf_bobe:pregame/player_reset_no_active_game

# if a game is active then don't allow ender pearl stasis chambers
# allow ender pearls to be alive for 20 seconds before being killed
execute if score $activegame BCTF_setup matches 1 as @e[type=minecraft:ender_pearl] run scoreboard players add @s BCTF_setup 1
execute as @e[type=minecraft:ender_pearl,scores={BCTF_setup=400..}] at @s run tellraw @a[distance=..30] ["",{text:"1",obfuscated:1b,color:"red",type:"text"},{text:" Ender Pearl Stasis Chambers are not allowed in CTF ",color:"gray",type:"text"},{text:"1",obfuscated:1b,color:"red",type:"text"}]
execute as @e[type=minecraft:ender_pearl,scores={BCTF_setup=400..}] run kill @s


# ender pearl delay flag interaction delay
execute if score $activegame BCTF_setup matches 1 as @a[scores={ender_pearl_used=1..}] run function ctf_bobe:enderpearl_flagdelay
execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=1..}] run scoreboard players remove @s ender_pearl_flag_delay 1

#execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=180}] run tellraw @s {"text":"9","color":"yellow"}
#execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=160}] run tellraw @s {"text":"8","color":"yellow"}
#execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=140}] run tellraw @s {"text":"7","color":"yellow"}
#execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=120}] run tellraw @s {"text":"6","color":"yellow"}
#execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=100}] run tellraw @s {"text":"5","color":"yellow"}
execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=80}] run tellraw @s {text:"4",color:"yellow",type:"text"}
execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=60}] run tellraw @s {text:"3",color:"yellow",type:"text"}
execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=40}] run tellraw @s {text:"2",color:"yellow",type:"text"}
execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=20}] run tellraw @s {text:"1",color:"yellow",type:"text"}
execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=0}] run tellraw @s {text:"✓",color:"green",bold:1b,type:"text"}

scoreboard players set @a[scores={ender_pearl_used=1..}] ender_pearl_used 0
execute as @a[tag=pearled_delay,scores={ender_pearl_flag_delay=0}] run tag @s remove pearled_delay



# make sure the forceloaded chunk on the flag bases havnt been removed
execute if score $30secTimer BCTF_setup matches 109 at @e[type=minecraft:area_effect_cloud,tag=redbase] run forceload add ~ ~ ~ ~
execute if score $30secTimer BCTF_setup matches 109 at @e[type=minecraft:area_effect_cloud,tag=bluebase] run forceload add ~ ~ ~ ~

execute if score $30secTimer BCTF_setup matches 50 as @a run attribute @s minecraft:waypoint_transmit_range base set 0

# newly spawned decoy commands
execute as @e[type=mannequin,tag=new_spawn] at @s run function ctf_bobe:decoys/new_decoy
# make decoy do things
execute if entity @e[type=mannequin,tag=decoy] run function ctf_bobe:decoys/running
# remove decoy team if no decoys alive
execute unless entity @e[type=mannequin,tag=decoy,team=B_Decoy] if score $30secTimer BCTF_setup matches 15 run team remove B_Decoy
execute unless entity @e[type=mannequin,tag=decoy,team=R_Decoy] if score $30secTimer BCTF_setup matches 15 run team remove R_Decoy

# commands just for me, bobe
scoreboard players enable _BOBE bobe_ranks
execute as @a[scores={bobe_ranks=1..},name=_BOBE] run function ctf_bobe:rankings
scoreboard players enable _BOBE bobe_troubleshoot
execute as @a[scores={bobe_troubleshoot=1..},name=_BOBE] run function ctf_bobe:troubleshooting
