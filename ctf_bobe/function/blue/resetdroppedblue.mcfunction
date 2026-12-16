
# reset dropped flag score
scoreboard players reset $blueflagdropped

#kill the armour stand
kill @e[type=minecraft:armor_stand,tag=DroppedBlueFlag]

# remove bossbar
bossbar remove minecraft:blueflagreset

# remove all forceloaded areas
forceload remove all
# forceload at base
execute as @e[type=minecraft:area_effect_cloud,tag=base] run forceload add ~ ~

# tellraw
tellraw @a ["",{text:"\n",type:"text"},{text:"The ",color:"gray",type:"text"},{text:"Blue Flag ",color:"blue",type:"text"},{text:"has been reset.",color:"gray",type:"text"},{text:"\n",type:"text"}]

# player for blue team (good news it returned!)
execute as @a[team=Blue] at @s run playsound minecraft:entity.ender_dragon.hurt master @s ~ ~ ~ 0.5 1.5
# play for red team (damn it returned)
execute as @a[team=Red] at @s run playsound minecraft:entity.ender_dragon.hurt master @s ~ ~ ~ 0.5 0
# custom sound
execute as @a at @s run playsound minecraft:blueflag.returned record @s ~ ~ ~ .5

# put flag armour stand back at base
execute as @e[type=minecraft:area_effect_cloud,tag=bluebase] at @s run summon minecraft:armor_stand ~ ~-.5 ~ {Invulnerable:1b,Marker:1b,Invisible:1b,NoBasePlate:0b,PersistenceRequired:1b,Tags:["Bbase_flag"],equipment:{head:{id:"minecraft:blue_concrete",components:{"minecraft:custom_model_data":{floats:[1.0f]}},count:1}}}

# stalemate skips the dropping flag function. (so these will cover that)
tag @a[team=Red] remove HasBlueFlag
function ctf_bobe:stalemate/stalemate_over


# this is a part of the system that lets the flag fall down. But to not let the players just keep digging under it to bury it
scoreboard players reset @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] DropFlag
tag @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] remove Dropped

# if compasses are on then update locator bar for blue flag
execute if score $givecompass BCTF_setup matches 1 run function ctf_bobe:locator_bar/locator_bar_bflag_at_base