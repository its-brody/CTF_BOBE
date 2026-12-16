# set up foreload clean up
execute if score @s[team=Blue] died matches 1 as @e[type=minecraft:armor_stand,tag=BlueSpawnPoint] at @s run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:300,Tags:["Bspawnpoint_cleanup"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}


# respawning player effects
execute if score @s respawn_timer matches 1..11 run effect give @s minecraft:blindness 3 1 true
execute if score @s respawn_timer matches 1..11 run effect give @s minecraft:slowness 1 175 true
execute if score @s respawn_timer matches 1..11 run effect give @s minecraft:regeneration 3 200 true
execute if score @s respawn_timer matches 1..11 run effect give @s minecraft:resistance 2 200 true
execute if score @s respawn_timer matches 1..11 run effect give @s minecraft:mining_fatigue 2 200 true
execute if score @s respawn_timer matches 10.. run title @s title ["",{text:"ʀᴇsᴘᴀᴡɴɪɴɢ.. ",color:"gray",type:"text"}]
execute if score @s respawn_timer matches 12 run title @s subtitle ["",{text:"12",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 11 run title @s subtitle ["",{text:"11",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 10 run title @s subtitle ["",{text:"10",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 9 run title @s subtitle ["",{text:"9",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 8 run title @s subtitle ["",{text:"8",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 7 run title @s subtitle ["",{text:"7",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 6 run title @s subtitle ["",{text:"6",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 5 run title @s title ["",{text:"ʀᴇsᴘᴀᴡɴɪɴɢ.. ",color:"gray",type:"text"}]
execute if score @s respawn_timer matches 5 run title @s subtitle ["",{text:"5",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 4 run title @s subtitle ["",{text:"4",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 3 run title @s subtitle ["",{text:"3",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 2 run title @s subtitle ["",{text:"2",color:"#CEA44B",type:"text"}]
execute if score @s respawn_timer matches 1 run title @s subtitle ["",{text:"1",color:"#CEA44B",type:"text"}]



#---------------------------#
# spread armour stand AND tp player to it (it makes sure its isn't too far from the flag) [supports underground bases] [UNLESS specific spawn points are on]
execute if score $specificspawn_on BCTF_setup matches 0 if score @s[team=Blue] respawn_timer matches 1 run function ctf_bobe:blue/spawn_location/search
execute if score $specificspawn_on BCTF_setup matches 1 as @a[scores={respawn_timer=1},team=Blue] run tp @e[type=minecraft:armor_stand,tag=BlueSpawnPoint,limit=1]
#---------------------------#

execute if entity @s[scores={respawn_timer=1..},team=Blue] run scoreboard players remove @s respawn_timer 1

# set death counter to 0
scoreboard players set @s died 0
