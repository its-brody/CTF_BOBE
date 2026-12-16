
# divide the scores by 10 before next command
execute as @a[scores={dmg_taken=1..},team=Red] run scoreboard players operation @s dmg_taken /= $divide dmg_taken
execute as @a[scores={dmg_taken=1..},team=Blue] run scoreboard players operation @s dmg_taken /= $divide dmg_taken

# remove team health if a team member takes damage
execute as @a[scores={dmg_taken=1..},team=Red] run scoreboard players operation $red_team_dmg dmg_taken -= @s dmg_taken
execute as @a[scores={dmg_taken=1..},team=Blue] run scoreboard players operation $blue_team_dmg dmg_taken -= @s dmg_taken

# up date bossbar
execute store result bossbar red_stalemate value run scoreboard players get $red_team_dmg dmg_taken
execute store result bossbar blue_stalemate value run scoreboard players get $blue_team_dmg dmg_taken

# reset players damage taken score
execute as @a[scores={dmg_taken=1..}] run scoreboard players reset @s dmg_taken

# update boss bars titles
bossbar set red_stalemate name ["",{text:"* ",bold:1b,color:"red",type:"text"},{text:"If the RED TEAM takes ",color:"yellow",type:"text"},{score:{name:"$red_team_dmg",objective:"dmg_taken"},bold:1b,color:"gold",type:"score"},{text:" Damage, your flag returns home.",color:"yellow",type:"text"},{text:" *",bold:1b,color:"red",type:"text"}]
bossbar set blue_stalemate name ["",{text:"* ",bold:1b,color:"blue",type:"text"},{text:"If the BLUE TEAM takes ",color:"yellow",type:"text"},{score:{name:"$blue_team_dmg",objective:"dmg_taken"},bold:1b,color:"gold",type:"score"},{text:" Damage, your flag returns home.",color:"yellow",type:"text"},{text:" *",bold:1b,color:"blue",type:"text"}]

# if red team loses stalemate
execute if score $red_team_dmg dmg_taken matches ..0 as @a[team=Red] at @s run playsound minecraft:block.note_block.didgeridoo master @s ~ ~ ~ 5 0
execute if score $red_team_dmg dmg_taken matches ..0 as @a[team=Red] at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ .2 .7
execute if score $red_team_dmg dmg_taken matches ..0 as @a[team=Blue] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 5 .2
execute if score $red_team_dmg dmg_taken matches ..0 as @a[team=Blue] at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ .5 1.5
execute if score $red_team_dmg dmg_taken matches ..0 run title @a title ""
execute if score $red_team_dmg dmg_taken matches ..0 run title @a[team=Red] subtitle ["",{text:"x ",obfuscated:1b,color:"#FCD054",type:"text"},{text:"We LOST their flag!",color:"red",type:"text"},{text:" x",obfuscated:1b,color:"#FCD054",type:"text"}]
execute if score $red_team_dmg dmg_taken matches ..0 run title @a[team=Blue] subtitle ["",{text:"x ",obfuscated:1b,color:"#FCD054",type:"text"},{text:"Your flag is SAFE",color:"blue",type:"text"},{text:" x",obfuscated:1b,color:"#FCD054",type:"text"}]
execute if score $red_team_dmg dmg_taken matches ..0 run function ctf_bobe:blue/resetdroppedblue


# if blue team loses stalemate
execute if score $blue_team_dmg dmg_taken matches ..0 as @a[team=Blue] at @s run playsound minecraft:block.note_block.didgeridoo master @s ~ ~ ~ 5 0
execute if score $blue_team_dmg dmg_taken matches ..0 as @a[team=Blue] at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ .2 .7
execute if score $blue_team_dmg dmg_taken matches ..0 as @a[team=Red] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 5 .2
execute if score $blue_team_dmg dmg_taken matches ..0 as @a[team=Red] at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ .5 1.5
execute if score $blue_team_dmg dmg_taken matches ..0 run title @a title ""
execute if score $blue_team_dmg dmg_taken matches ..0 run title @a[team=Blue] subtitle ["",{text:"x ",obfuscated:1b,color:"#FCD054",type:"text"},{text:"We LOST their flag!",color:"blue",type:"text"},{text:" x",obfuscated:1b,color:"#FCD054",type:"text"}]
execute if score $blue_team_dmg dmg_taken matches ..0 run title @a[team=Red] subtitle ["",{text:"x ",obfuscated:1b,color:"#FCD054",type:"text"},{text:"Your flag is SAFE",color:"red",type:"text"},{text:" x",obfuscated:1b,color:"#FCD054",type:"text"}]
execute if score $blue_team_dmg dmg_taken matches ..0 run function ctf_bobe:red/resetdroppedred





# if stalemate is taking too long then start to damage both teams
execute if score $blue_team_dmg dmg_taken matches 1.. if score $red_team_dmg dmg_taken matches 1.. run scoreboard players add $the_stalemate_ender BCTF_setup 1

# announce that teams will take damage every 3 seconds
execute if score $the_stalemate_ender BCTF_setup matches 3600 run title @a title ""
execute if score $the_stalemate_ender BCTF_setup matches 3600 run title @a subtitle ["",{text:"x ",obfuscated:1b,color:"#FCD054",type:"text"},{text:"Teams will take 1 damage every 3 seconds",color:"yellow",type:"text"},{text:" x",obfuscated:1b,color:"#FCD054",type:"text"}]
execute if score $the_stalemate_ender BCTF_setup matches 3600 run tellraw @a ["",{text:"x ",obfuscated:1b,color:"#FCD054",type:"text"},{text:"Stalemate: Teams will take 1 damage every 3 seconds",color:"yellow",type:"text"},{text:" x",obfuscated:1b,color:"#FCD054",type:"text"}]

# if stale mate has reached 3mins damage both teams every 5 seconds
execute if score $the_stalemate_ender BCTF_setup matches 3600.. run scoreboard players add $stalemate_dmg_both BCTF_setup 1

execute if score $stalemate_dmg_both BCTF_setup matches 60 run scoreboard players remove $red_team_dmg dmg_taken 1
execute if score $stalemate_dmg_both BCTF_setup matches 60 run scoreboard players remove $blue_team_dmg dmg_taken 1
execute if score $stalemate_dmg_both BCTF_setup matches 60.. run scoreboard players set $stalemate_dmg_both BCTF_setup 0
