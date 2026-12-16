
# tellraw about game being paused
tellraw @a ["",{text:"\n"},{text:"* ",bold:true,color:"gold"},{text:"Resume Game",bold:true,color:"gray"},{text:" *",bold:true,color:"gold"},{text:"\n"}]
title @a title ['',{text:"* ",bold:true,color:"gold"},{text:"Resume Game",color:"gray"},{text:" *",bold:true,color:"gold"}]

# freeze players
effect clear @a[tag=paused] minecraft:slowness
effect clear @a[tag=paused] minecraft:mining_fatigue
execute as @a[tag=paused] run attribute @s minecraft:jump_strength base reset

tag @a remove paused



# tellraw to the function command runner that they can full pause game
tellraw @s ["",{text:"\n"},{text:"* ",bold:true,color:"gold"},{text:"Players have been UNFrozen",underlined:true,color:"aqua"},{text:" *",bold:true,color:"gold"},{text:"\n"},{text:"\n"},{text:"* ",bold:true,obfuscated:true,color:"gold"},{text:"RESUME the game too, use the command below..",color:"#F7CD78"},{text:" *",bold:true,obfuscated:true,color:"gold"},{text:"\n"},{text:"'/tick unfreeze'",italic:true,color:"gold",click_event:{action:"suggest_command",command:"/tick unfreeze"},hover_event:{action:"show_text",value:[{text:"'click!'"}]}},{text:"\n"}]