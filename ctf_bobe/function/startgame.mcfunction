

# set to 0 so it doesn't show the last prompt at begining of next setup
scoreboard players set $current_prompt BCTF_setup 0

# give active game a score of 1
scoreboard players set $activegame BCTF_setup 1

# reset $intiate score
scoreboard players set $initiate BCTF_setup 0

# title that game started
title @a title {text:"Game Started",color:"gray",type:"text"}
title @a subtitle ["",{text:"Capture ",color:"gold",type:"text"},{score:{name:"$flags2win",objective:"BCTF_setup"},color:"gray",type:"score"},{text:" flag(s) to win!",color:"gold",type:"text"}]

# add endrod
execute as @e[type=minecraft:area_effect_cloud,tag=base] at @s run setblock ~ ~ ~ minecraft:end_rod[facing=down]
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run summon minecraft:armor_stand ~ ~-.5 ~ {Invulnerable:1b,Marker:1b,Invisible:1b,NoBasePlate:0b,PersistenceRequired:1b,Tags:["Rbase_flag"],equipment:{head:{id:"minecraft:red_concrete",components:{"minecraft:custom_model_data":{floats:[1.0f]}},count:1}}}
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run summon minecraft:armor_stand ~ ~-.5 ~ {Invulnerable:1b,Marker:1b,Invisible:1b,NoBasePlate:0b,PersistenceRequired:1b,Tags:["Bbase_flag"],equipment:{head:{id:"minecraft:blue_concrete",components:{"minecraft:custom_model_data":{floats:[1.0f]}},count:1}}}

# set title times
title @a times 10 80 10

# set fake player scores
scoreboard players set Blue caps 0
scoreboard players set Red caps 0
# show caps on sidebar
#scoreboard objectives setdisplay sidebar caps

# set everyones Kills/deaths to 0
scoreboard players set @a gamedeaths 0
scoreboard players set @a gamekills 0

# title times
title @a times 10 80 10

# turn flag locator bar is turned on
execute if score $givecompass BCTF_setup matches 1 run function ctf_bobe:locator_bar/locator_bar_start

# allow them to get compass's
#execute if score $givecompass BCTF_setup matches 1 run scoreboard players enable @a Give_Compass
# give compasses if they were selected
#execute if score $givecompass BCTF_setup matches 1 run function ctf_bobe:pregame/give_compasses

# turn command feedback back on
gamerule sendCommandFeedback true

# incase some users still have this trigger to choose team, remove it
scoreboard players reset * team_chooser