

execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] store result score @s x run data get entity @s Pos[0]
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] store result score @s y run data get entity @s Pos[1]
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] store result score @s z run data get entity @s Pos[2]


# find distance (run the command twice a second)
execute as @a[team=Blue] at @s if entity @e[type=minecraft:armor_stand,distance=..250,tag=DroppedBlueFlag] run function ctf_bobe:blue/track_flag/distance
# set distance to -1 if they are far away
execute as @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] at @s run scoreboard players set @a[distance=251..,team=Blue] flag_distance -1

# tellraws when closer to take flag
execute as @a[team=Blue] at @s if entity @e[type=minecraft:armor_stand,x=0,tag=DroppedBlueFlag] if score @s flag_distance matches 0..250 run title @s actionbar ["",{text:"K: ",color:"gray",type:"text"},{score:{name:"@s",objective:"gamekills"},color:"dark_red",type:"score"},"     ",{score:{name:"Red",objective:"caps"},color:"#FD8181",type:"score"},{text:" ⚐",color:"red",type:"text"},"  ",{score:{name:"Blue",objective:"caps"},color:"#9494FF",type:"score"},{text:" ⚐",color:"blue",type:"text"},"  ",{text:"Your Flag: ",bold:1b,color:"blue",type:"text"},{score:{name:"@s",objective:"flag_distance"},color:"gray",type:"score"},{text:" Blocks away",color:"gray",type:"text"}]

# tellraws (overworld)
execute as @a[team=Blue] at @s in overworld if entity @e[type=minecraft:armor_stand,x=0,tag=DroppedBlueFlag] unless entity @e[type=minecraft:armor_stand,distance=..250,tag=DroppedBlueFlag] run title @s actionbar ["",{text:"K: ",color:"gray",type:"text"},{score:{name:"@s",objective:"gamekills"},color:"dark_red",type:"score"},{text:"     ",type:"text"},{score:{name:"Red",objective:"caps"},color:"#FD8181",type:"score"},{text:" ⚐",color:"red",type:"text"},{text:"  ",color:"gray",type:"text"},{score:{name:"Blue",objective:"caps"},color:"#9494FF",type:"score"},{text:" ⚐",color:"blue",type:"text"},{text:"  ",type:"text"},{text:"Your Flag: ",bold:1b,color:"blue",type:"text"},{score:{name:"@e[type=minecraft:armor_stand,tag=DroppedBlueFlag,limit=1]",objective:"x"},color:"gray",type:"score"},{text:"  ",type:"text"},{score:{name:"@e[type=minecraft:armor_stand,tag=DroppedBlueFlag,limit=1]",objective:"y"},color:"gray",type:"score"},{text:"  ",type:"text"},{score:{name:"@e[type=minecraft:armor_stand,tag=DroppedBlueFlag,limit=1]",objective:"z"},color:"gray",type:"score"}]

# (nether)
execute as @a[team=Blue] at @s in the_nether if entity @e[type=minecraft:armor_stand,x=0,tag=DroppedBlueFlag] unless entity @e[type=minecraft:armor_stand,distance=..250,tag=DroppedBlueFlag] run title @s actionbar ["",{text:"K: ",color:"gray",type:"text"},{score:{name:"@s",objective:"gamekills"},color:"dark_red",type:"score"},{text:"     ",type:"text"},{score:{name:"Red",objective:"caps"},color:"#FD8181",type:"score"},{text:" ⚐",color:"red",type:"text"},{text:"  ",color:"gray",type:"text"},{score:{name:"Blue",objective:"caps"},color:"#9494FF",type:"score"},{text:" ⚐",color:"blue",type:"text"},{text:"  ",type:"text"},{text:"Your Flag: ",bold:1b,color:"blue",type:"text"},{score:{name:"@e[type=minecraft:armor_stand,tag=DroppedBlueFlag,limit=1]",objective:"x"},color:"gray",type:"score"},{text:"  ",type:"text"},{score:{name:"@e[type=minecraft:armor_stand,tag=DroppedBlueFlag,limit=1]",objective:"y"},color:"gray",type:"score"},{text:"  ",type:"text"},{score:{name:"@e[type=minecraft:armor_stand,tag=DroppedBlueFlag,limit=1]",objective:"z"},color:"gray",type:"score"},{text:" (nether)",italic:0b,color:"gray",type:"text"}]
