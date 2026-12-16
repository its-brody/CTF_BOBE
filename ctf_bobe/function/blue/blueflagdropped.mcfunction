# tag DroppedBlueFlag armour stand dropped
tag @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] add Dropped

# timer so flag waits two seconds before able to pick up again
scoreboard players add $flagdelaypickupBLUE BCTF_setup 40

tag @s remove HasBlueFlag

scoreboard players set $blueflagdropped BCTF_setup 1

scoreboard players reset @s loggedout

# make boss bar (value is set depending on speed selected)
bossbar add blueflagreset {text:"Blue Flag Reset",color:"#5D59AB",type:"text"}
bossbar set minecraft:blueflagreset players @a
bossbar set minecraft:blueflagreset visible true
bossbar set minecraft:blueflagreset color blue

# start timer for flag to reset
# FAST RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 1 unless score $blueflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:blue/dropped_reset_timer/fast
# add 15% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Red] unless entity @a[tag=just_dropped_flag,team=Red] if score $flag_reset_speed BCTF_setup matches 1 unless score $blueflagdroptimer BCTF_setup matches 510.. run scoreboard players add $blueflagdroptimer BCTF_setup 90

# NORMAL RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 2 unless score $blueflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:blue/dropped_reset_timer/normal
# add 10% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Red] unless entity @a[tag=just_dropped_flag,team=Red] if score $flag_reset_speed BCTF_setup matches 2 unless score $blueflagdroptimer BCTF_setup matches 1440.. run scoreboard players add $blueflagdroptimer BCTF_setup 160

# SLOW RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 3 unless score $blueflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:blue/dropped_reset_timer/slow
# add 6.66% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Red] unless entity @a[tag=just_dropped_flag,team=Red] if score $flag_reset_speed BCTF_setup matches 3 unless score $blueflagdroptimer BCTF_setup matches 2800.. run scoreboard players add $blueflagdroptimer BCTF_setup 200

# SLOWER RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 4 unless score $blueflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:blue/dropped_reset_timer/slower
# add 5% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Red] unless entity @a[tag=just_dropped_flag,team=Red] if score $flag_reset_speed BCTF_setup matches 4 unless score $blueflagdroptimer BCTF_setup matches 5700.. run scoreboard players add $blueflagdroptimer BCTF_setup 300

# SLOWEST RESET SPEED
execute if score $flag_reset_speed BCTF_setup matches 5 unless score $blueflagdroptimer BCTF_setup matches 1.. run function ctf_bobe:blue/dropped_reset_timer/slowest
# add 5% to drop timer unless it was just dropped
execute if entity @a[scores={dropflag_fail_safe=1..10},team=Red] unless entity @a[tag=just_dropped_flag,team=Red] if score $flag_reset_speed BCTF_setup matches 5 unless score $blueflagdroptimer BCTF_setup matches 11400.. run scoreboard players add $blueflagdroptimer BCTF_setup 600

# this is to prevent adding time from purposely dropping the flag
tag @a[tag=just_dropped_flag,team=Red] remove just_dropped_flag

# tellraw
tellraw @a ["",{text:"\n",type:"text"},{text:"The ",color:"gray",type:"text"},{text:"Blue Flag ",color:"blue",type:"text"},{text:"has been dropped.",color:"gray",type:"text"},{text:"\n",type:"text"}]
# title
title @a title " "
title @a[team=Blue] subtitle ["",{text:"Your Flag ",color:"blue",type:"text"},{text:"has been dropped.",color:"gray",type:"text"}]
title @a[team=Red] subtitle ["",{text:"We dropped their flag.",color:"gray",type:"text"}]
# your team dropped it
execute as @a[team=Red] at @s run playsound minecraft:block.ender_chest.open master @s ~ ~ ~ 1 2
# enemy team dropped it
execute as @a[team=Blue] at @s run playsound minecraft:block.lantern.break master @s ~ ~ ~ 1 0
# custom sound
execute as @a at @s run playsound minecraft:blueflag.dropped record @s ~ ~ ~ .5

# put block on armour stand so it can show glowing
data merge entity @e[type=minecraft:armor_stand,tag=DroppedBlueFlag,limit=1] {Team:"Blue",equipment:{head:{id:"minecraft:blue_concrete",components:{"minecraft:custom_model_data":{floats:[1.0f]}},count:1}}}
effect give @e[type=minecraft:armor_stand,tag=DroppedBlueFlag,limit=1] minecraft:glowing 999 0 true
