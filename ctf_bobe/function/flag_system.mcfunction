
# particle above bases unless someone takes the flag
#execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s unless entity @a[team=Blue,tag=HasRedFlag] unless score $redflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.6,0.0,0.0],scale:4} ~ ~1 ~ 0 0 0 0 1 force
#execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s unless entity @a[team=Red,tag=HasBlueFlag] unless score $blueflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.0,0.0,1.0],scale:4} ~ ~1 ~ 0 0 0 0 1 force

# redflag was taken run function
execute as @a[tag=!pearled_delay,team=Blue] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..1,tag=redbase] unless entity @a[tag=HasRedFlag,team=Blue] unless score $redflagdropped BCTF_setup matches 1 run function ctf_bobe:red/redflag_taken
# blueflag was taken run function
execute as @a[tag=!pearled_delay,team=Red] at @s if entity @e[type=minecraft:area_effect_cloud,distance=..1,tag=bluebase] unless entity @a[tag=HasBlueFlag,team=Red] unless score $blueflagdropped BCTF_setup matches 1 run function ctf_bobe:blue/blueflag_taken


# dropped flag prepare stuff
# teleport flagdropped baby armour stand to players with the flag
execute as @a[tag=HasRedFlag,team=Blue] at @s unless score @s dropflag matches 1.. if score $sectimer BCTF_setup matches 10 run tp @e[type=minecraft:armor_stand,tag=DroppedRedFlag] ~ ~ ~
execute as @a[tag=HasBlueFlag,team=Red] at @s unless score @s dropflag matches 1.. if score $sectimer BCTF_setup matches 10 run tp @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] ~ ~ ~


# captured red flag
# if player has flag and captures it run function (unless there is a stalemate delay score)=[this was made because players could cap for a tick if they sat on their flagpost if enemy team just dropped flag]
execute as @a[tag=HasRedFlag,team=Blue] at @s unless score $delay_capping stalemate_end_cap_delay matches 1.. if entity @e[type=minecraft:area_effect_cloud,distance=..1,tag=bluebase] unless entity @a[tag=HasBlueFlag,team=Red] unless score $blueflagdropped BCTF_setup matches 1 run function ctf_bobe:red/cap_redflag

# captured blue flag
# if player has flag and captures it run function (unless there is a stalemate delay score)=[this was made because players could cap for a tick if they sat on their flagpost if enemy team just dropped flag]
execute as @a[tag=HasBlueFlag,team=Red] at @s unless score $delay_capping stalemate_end_cap_delay matches 1.. if entity @e[type=minecraft:area_effect_cloud,distance=..1,tag=redbase] unless entity @a[tag=HasRedFlag,team=Blue] unless score $redflagdropped BCTF_setup matches 1 run function ctf_bobe:blue/cap_blueflag



#######################################

# dropped flag commands
# the dropped blue flag version
# if a player on red dies or logs out with flag trigger function
execute as @a[tag=HasBlueFlag,scores={dropflag=1..},team=Red] at @s run function ctf_bobe:blue/blueflagdropped
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] at @s unless entity @a[tag=HasBlueFlag,team=Red] unless score $blueflagdropped BCTF_setup matches 1 run function ctf_bobe:blue/blueflagdropped
# particles at dropped blue flag
#execute as @e[type=armor_stand,tag=DroppedBlueFlag] at @s if score $blueflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.0,0.0,1.0],scale:4} ~ ~1 ~ 0 0 0 0 1 force
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] at @s if score $blueflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.0,0.0,1.0],scale:1.0f} ~ ~5 ~ 0 2 0 0 5 force
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] at @s if score $blueflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.0,0.0,1.0],scale:1.0f} ~ ~10 ~ 0 2 0 0 5 force
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] at @s if score $blueflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.0,0.0,1.0],scale:1.0f} ~ ~15 ~ 0 2 0 0 5 force

# timer to reset flag if it isnt touched
execute if score $blueflagdropped BCTF_setup matches 1 store result bossbar blueflagreset value run scoreboard players get $blueflagdroptimer BCTF_setup
execute if score $blueflagdropped BCTF_setup matches 1 run scoreboard players remove $blueflagdroptimer BCTF_setup 1
execute if score $blueflagdropped BCTF_setup matches 1 if score $blueflagdroptimer BCTF_setup matches ..0 run function ctf_bobe:blue/resetdroppedblue
# let red players pick the flag back up again after it dropped
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag,tag=!relog_delay] at @s if entity @a[distance=..0.85,tag=!pearled_delay,team=Red] if score $blueflagdropped BCTF_setup matches 1 if score $flagdelaypickupBLUE BCTF_setup matches 0 as @p[team=Red] run function ctf_bobe:blue/blueflagpickedupagain
# make it fall down if there is air under it (unless they have been on a block for 3 seconds)
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] at @s unless score @s DropFlag matches 60.. if block ~ ~-0.1 ~ #minecraft:under_flag_fall run tp @s ~ ~-.1 ~





# if on ground for 3 seconds then make it no longer able to fall down (THIS IS FOR BOTH FLAGS)
execute as @e[type=minecraft:armor_stand,tag=Dropped] at @s unless score @s DropFlag matches 60.. if block ~ ~-0.1 ~ #minecraft:under_flag_stop_fall run scoreboard players add @s DropFlag 1




# the dropped red flag version
# if a player on red dies or logs out with flag trigger function
execute as @a[tag=HasRedFlag,scores={dropflag=1..},team=Blue] at @s run function ctf_bobe:red/redflagdropped
execute as @e[type=minecraft:armor_stand,tag=DroppedRedFlag] at @s unless entity @a[tag=HasRedFlag,team=Blue] unless score $redflagdropped BCTF_setup matches 1 run function ctf_bobe:red/redflagdropped
# particles at dropped red flag
#execute as @e[type=armor_stand,tag=DroppedRedFlag] at @s if score $redflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.6,0.0,0.0],scale:4} ~ ~18 ~ .5 .5 .5 0 1 force
execute as @e[type=minecraft:armor_stand,tag=DroppedRedFlag] at @s if score $redflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.6,0.0,0.0],scale:1.0f} ~ ~5 ~ 0 2 0 0 5 force
execute as @e[type=minecraft:armor_stand,tag=DroppedRedFlag] at @s if score $redflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.6,0.0,0.0],scale:1.0f} ~ ~10 ~ 0 2 0 0 5 force
execute as @e[type=minecraft:armor_stand,tag=DroppedRedFlag] at @s if score $redflagdropped BCTF_setup matches 1 run particle minecraft:dust{color:[0.6,0.0,0.0],scale:1.0f} ~ ~15 ~ 0 2 0 0 5 force


# timer to reset flag if it isnt touched
execute if score $redflagdropped BCTF_setup matches 1 store result bossbar redflagreset value run scoreboard players get $redflagdroptimer BCTF_setup
execute if score $redflagdropped BCTF_setup matches 1 run scoreboard players remove $redflagdroptimer BCTF_setup 1
execute if score $redflagdropped BCTF_setup matches 1 if score $redflagdroptimer BCTF_setup matches ..0 run function ctf_bobe:red/resetdroppedred
# let blue players pick the flag back up again after it dropped
execute as @e[type=minecraft:armor_stand,tag=DroppedRedFlag,tag=!relog_delay] at @s if entity @a[distance=..0.85,tag=!pearled_delay,team=Blue] if score $redflagdropped BCTF_setup matches 1 if score $flagdelaypickupRED BCTF_setup matches 0 as @p[team=Blue] run function ctf_bobe:red/redflagpickedupagain
# make it fall down if there is air under it
execute as @e[type=minecraft:armor_stand,tag=DroppedRedFlag] at @s unless score @s DropFlag matches 60.. if block ~ ~-0.1 ~ #minecraft:under_flag_fall run tp @s ~ ~-.1 ~

#############################################



# forceload where the dropped flags are
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] at @s run function ctf_bobe:droppedforceload
execute as @e[type=minecraft:armor_stand,tag=DroppedRedFlag] at @s run function ctf_bobe:droppedforceload


# if a team has the winning amount then end the game
execute if score Blue caps = $flags2win BCTF_setup run function ctf_bobe:win
execute if score Red caps = $flags2win BCTF_setup run function ctf_bobe:win



# give players with flag particles
execute as @a[tag=HasRedFlag,team=Blue] at @s run particle minecraft:dust{color:[0.6,0.0,0.0],scale:2.0f} ~ ~3 ~ 0 0 0 0 1 force
execute as @a[tag=HasBlueFlag,team=Red] at @s run particle minecraft:dust{color:[0.0,0.0,1.0],scale:2.0f} ~ ~3 ~ 0 0 0 0 1 force
# make them glow and slowness
execute as @a[tag=HasRedFlag,team=Blue] run effect give @s minecraft:glowing 1 0 true
execute as @a[tag=HasRedFlag,team=Blue] run effect give @s minecraft:slowness 1 0 true
#execute as @a[team=Blue,tag=HasRedFlag] run effect give @s minecraft:weakness 1 0 true
execute as @a[tag=HasBlueFlag,team=Red] run effect give @s minecraft:glowing 1 0 true
execute as @a[tag=HasBlueFlag,team=Red] run effect give @s minecraft:slowness 1 0 true
#execute as @a[team=Red,tag=HasBlueFlag] run effect give @s minecraft:weakness 1 0 true


# firework for when the flag is taken or on ground (if there is enough space for it)
execute if score $fireworkflag BCTF_setup matches 299 as @e[type=minecraft:armor_stand,tag=DroppedRedFlag] at @s if block ~ ~3 ~ minecraft:air if blocks ~ ~2 ~ ~ ~8 ~ ~ ~1 ~ masked run summon minecraft:firework_rocket ~ ~5 ~ {LifeTime:25,Tags:["red_firework"],FireworksItem:{id:"minecraft:firework_rocket",components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_trail:1b,colors:[I;16711680],fade_colors:[I;16711680]}]}},count:1}}
execute if score $fireworkflag BCTF_setup matches 299 as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] at @s if block ~ ~3 ~ minecraft:air if blocks ~ ~2 ~ ~ ~8 ~ ~ ~1 ~ masked run summon minecraft:firework_rocket ~ ~5 ~ {LifeTime:25,Tags:["blue_firework"],FireworksItem:{id:"minecraft:firework_rocket",components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_trail:1b,colors:[I;3698175],fade_colors:[I;4885759]}]}},count:1}}

# force particles on Fireworks
execute if score $fireworkflag BCTF_setup matches 0..25 as @e[type=minecraft:firework_rocket,tag=red_firework] at @s run particle minecraft:flame ~ ~2 ~ 0.25 0.25 0.25 0.25 3 force
execute if score $fireworkflag BCTF_setup matches 20..100 as @e[type=minecraft:firework_rocket,tag=red_firework] at @s run particle minecraft:dust{color:[1.0,0.0,0.0],scale:4.0f} ~ ~2 ~ 0.5 0.5 0.5 0 25 force
execute if score $fireworkflag BCTF_setup matches 0..25 as @e[type=minecraft:firework_rocket,tag=blue_firework] at @s run particle minecraft:soul_fire_flame ~ ~2 ~ 0.25 0.25 0.25 0.08 3 force
execute if score $fireworkflag BCTF_setup matches 20..100 as @e[type=minecraft:firework_rocket,tag=blue_firework] at @s run particle minecraft:dust{color:[0.0,0.0,3.0],scale:4.0f} ~ ~2 ~ 0.5 0.5 0.5 0 25 force


# if a play no longer has the flag give them back their helmet
execute as @a[tag=Bflag_helmet,tag=!HasBlueFlag,team=Red] run function loadout:helmet/replace_helm_1p
execute as @a[tag=Rflag_helmet,tag=!HasRedFlag,team=Blue] run function loadout:helmet/replace_helm_1p

# log out penalty system
execute if score $blue_penalty BCTF_setup matches 1.. run scoreboard players remove $blue_penalty BCTF_setup 1
execute store result bossbar blue_penalty value run scoreboard players get $blue_penalty BCTF_setup
execute if score $blue_penalty BCTF_setup matches 0 run bossbar remove blue_penalty


# Allow players with flag to drop flag
scoreboard players enable @a[tag=HasBlueFlag] DropFlag
scoreboard players enable @a[tag=HasRedFlag] DropFlag
# if player drops flag run function
execute as @a if score @s DropFlag matches 1.. run function ctf_bobe:trigger_dropflag
# dont allow anyone without flag to use command
scoreboard players reset @a[tag=!HasBlueFlag,team=Red] DropFlag
scoreboard players reset @a[tag=!HasRedFlag,team=Blue] DropFlag



# When A player tries to cap the flag without having their own flag, use function to show them msg
# the reason these two command dont trigger on a normal cap is because the tag 'Has__Flag' is removed before it gets to these
execute as @a[tag=HasRedFlag,team=Blue] at @s unless score @s cap_warning matches 1..600 if entity @e[type=minecraft:area_effect_cloud,distance=..0.85,tag=bluebase] run function ctf_bobe:cap_warning_cmds
execute as @a[tag=HasBlueFlag,team=Red] at @s unless score @s cap_warning matches 1..600 if entity @e[type=minecraft:area_effect_cloud,distance=..0.85,tag=redbase] run function ctf_bobe:cap_warning_cmds

# once they get the tag remove their score to they can see the msg again in 30 seconds
execute as @a[tag=cap_msg_delay,team=!] run scoreboard players remove @s cap_warning 1
# remove tag once its been 30 seconds
execute as @a[tag=cap_msg_delay,team=!] if score @s cap_warning matches ..0 run tag @s remove cap_msg_delay
# reset their score once its below 0
execute as @a[team=!] if score @s cap_warning matches ..0 run scoreboard players reset @s cap_warning



# delay ability to cap flag if a stale mate has just ended

# if stalemate is over and there is still a cap delay, start the delay
execute if score $stalemate_timer BCTF_setup matches 0 if score $delay_capping stalemate_end_cap_delay matches 1.. run scoreboard players remove $delay_capping stalemate_end_cap_delay 1