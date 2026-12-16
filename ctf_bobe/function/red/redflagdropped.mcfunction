# tag DroppedBlueFlag armour stand dropped
tag @e[type=minecraft:armor_stand,tag=DroppedRedFlag] add Dropped

# timer so flag waits two seconds before able to pick up again
scoreboard players add $flagdelaypickupRED BCTF_setup 40

tag @s remove HasRedFlag

scoreboard players set $redflagdropped BCTF_setup 1

scoreboard players reset @s loggedout

# make boss bar (value is set depending on speed selected)
bossbar add redflagreset {text:"Red Flag Reset",color:"#B96764",type:"text"}
bossbar set minecraft:redflagreset players @a
bossbar set minecraft:redflagreset visible true
bossbar set minecraft:redflagreset color red

# start timer for flag to reset
# FAST RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 1 unless score $redflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:red/dropped_reset_timer/fast
# add 15% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Blue] unless entity @a[tag=just_dropped_flag,team=Blue] if score $flag_reset_speed BCTF_setup matches 1 unless score $redflagdroptimer BCTF_setup matches 510.. run scoreboard players add $redflagdroptimer BCTF_setup 90

# NORMAL RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 2 unless score $redflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:red/dropped_reset_timer/normal
# add 10% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Blue] unless entity @a[tag=just_dropped_flag,team=Blue] if score $flag_reset_speed BCTF_setup matches 2 unless score $redflagdroptimer BCTF_setup matches 1440.. run scoreboard players add $redflagdroptimer BCTF_setup 160

# SLOW RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 3 unless score $redflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:red/dropped_reset_timer/slow
# add 8% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Blue] unless entity @a[tag=just_dropped_flag,team=Blue] if score $flag_reset_speed BCTF_setup matches 3 unless score $redflagdroptimer BCTF_setup matches 2800.. run scoreboard players add $redflagdroptimer BCTF_setup 200

# SLOWER RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 4 unless score $redflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:red/dropped_reset_timer/slower
# add 7% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Blue] unless entity @a[tag=just_dropped_flag,team=Blue] if score $flag_reset_speed BCTF_setup matches 4 unless score $redflagdroptimer BCTF_setup matches 5700.. run scoreboard players add $redflagdroptimer BCTF_setup 300

# SLOWEST RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 5 unless score $redflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:red/dropped_reset_timer/slowest
# add 6% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Blue] unless entity @a[tag=just_dropped_flag,team=Blue] if score $flag_reset_speed BCTF_setup matches 5 unless score $redflagdroptimer BCTF_setup matches 11400.. run scoreboard players add $redflagdroptimer BCTF_setup 600

# this is to prevent adding time from purposely dropping the flag
tag @a[tag=just_dropped_flag,team=Blue] remove just_dropped_flag


# tellraw
tellraw @a ["",{text:"\n",type:"text"},{text:"The ",color:"gray",type:"text"},{text:"Red Flag ",color:"red",type:"text"},{text:"has been dropped.",color:"gray",type:"text"},{text:"\n",type:"text"}]
# title
title @a title " "
title @a[team=Red] subtitle ["",{text:"Your Flag ",color:"red",type:"text"},{text:"has been dropped.",color:"gray",type:"text"}]
title @a[team=Blue] subtitle ["",{text:"We dropped their flag.",color:"gray",type:"text"}]
# your team dropped it
execute as @a[team=Blue] at @s run playsound minecraft:block.ender_chest.open master @s ~ ~ ~ 1 2
# enemy team dropped it
execute as @a[team=Red] at @s run playsound minecraft:block.lantern.break master @s ~ ~ ~ 1 0
# custom sound
execute as @a at @s run playsound minecraft:redflag.dropped record @s ~ ~ ~ .5

# put block on armour stand so it can show glowing
data merge entity @e[type=minecraft:armor_stand,tag=DroppedRedFlag,limit=1] {Team:"Red",equipment:{head:{id:"minecraft:red_concrete",components:{"minecraft:custom_model_data":{floats:[1.0f]}},count:1}}}
effect give @e[type=minecraft:armor_stand,tag=DroppedRedFlag,limit=1] minecraft:glowing 999 0 true
