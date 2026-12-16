tellraw @s ["",{text:"1 ",obfuscated:1b,color:"gold",type:"text"},{text:"Ender Pearl Delay: ",bold:1b,underlined:1b,color:"yellow",type:"text"},"\n","\n",{text:"You CAN'T pick up the enemy's flag for... ",color:"yellow",type:"text"},"\n",{text:"10 Seconds..",color:"yellow",type:"text"}]


scoreboard players set @s ender_pearl_used 0

tag @s add pearled_delay

scoreboard players set @s ender_pearl_flag_delay 200

# if they have the flag force them to drop it
execute if entity @s[tag=HasBlueFlag,team=Red] at @s run function ctf_bobe:blue/blueflagdropped
execute if entity @s[tag=HasRedFlag,team=Blue] at @s run function ctf_bobe:red/redflagdropped
