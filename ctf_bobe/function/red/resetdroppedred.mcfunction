
# reset dropped flag score
scoreboard players reset $redflagdropped

#kill the armour stand
kill @e[type=minecraft:armor_stand,tag=DroppedRedFlag]

# remove bossbar
bossbar remove minecraft:redflagreset

# remove all forceloaded areas
forceload remove all
# forceload at base
execute as @e[type=minecraft:area_effect_cloud,tag=base] run forceload add ~ ~

# tellraw
tellraw @a ["",{text:"\n",type:"text"},{text:"The ",color:"gray",type:"text"},{text:"Red Flag ",color:"red",type:"text"},{text:"has been reset.",color:"gray",type:"text"},{text:"\n",type:"text"}]

# player for red team (good news it returned!)
execute as @a[team=Red] at @s run playsound minecraft:entity.ender_dragon.hurt master @s ~ ~ ~ 0.5 1.5
# play for blue team (damn it returned)
execute as @a[team=Blue] at @s run playsound minecraft:entity.ender_dragon.hurt master @s ~ ~ ~ 0.5 0
# custom sound
execute as @a at @s run playsound minecraft:redflag.returned record @s ~ ~ ~ .5

# put flag armour stand back at base
execute as @e[type=minecraft:area_effect_cloud,tag=redbase] at @s run summon minecraft:armor_stand ~ ~-.5 ~ {Invulnerable:1b,Marker:1b,Invisible:1b,NoBasePlate:0b,PersistenceRequired:1b,Tags:["Rbase_flag"],equipment:{head:{id:"minecraft:red_concrete",components:{"minecraft:custom_model_data":{floats:[1.0f]}},count:1}}}


# stalemate skips the dropping flag function. (so these will cover that)
tag @a[team=Blue] remove HasRedFlag
function ctf_bobe:stalemate/stalemate_over

# this is a part of the system that lets the flag fall down. But to not let the players just keep digging under it to bury it
scoreboard players reset @e[type=minecraft:armor_stand,tag=DroppedRedFlag] DropFlag
tag @e[type=minecraft:armor_stand,tag=DroppedRedFlag] remove Dropped

# if compasses are on then update locator bar for red flag
execute if score $givecompass BCTF_setup matches 1 run function ctf_bobe:locator_bar/locator_bar_rflag_at_base