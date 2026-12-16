
# tellraw about game being paused
tellraw @a ["",{text:"\n"},{text:"* ",bold:true,color:"gold"},{text:"Game Has been Paused by OP",bold:true,color:"gray"},{text:" *",bold:true,color:"gold"},{text:"\n"}]
title @a title ['',{text:"* ",bold:true,color:"gold"},{text:"PAUSED",color:"gray"},{text:" *",bold:true,color:"gold"}]

tag @a[name=!_BOBE] add paused

# freeze players
effect give @a[tag=paused] minecraft:slowness infinite 255 true
effect give @a[tag=paused] minecraft:mining_fatigue infinite 255 true
execute as @a[tag=paused] run attribute @s minecraft:jump_strength base set 0



# tellraw to the function command runner that they can full pause game
tellraw @s ["",{text:"\n"},{text:"* ",bold:true,color:"gold"},{text:"Players have been Frozen",underlined:true,color:"aqua"},{text:" *",bold:true,color:"gold"},{text:"\n"},{text:"\n"},{text:"* ",bold:true,obfuscated:true,color:"gold"},{text:"Pause the game too, use the command below..",color:"#F7CD78"},{text:" *",bold:true,obfuscated:true,color:"gold"},{text:"\n"},{text:"'/tick freeze'",italic:true,color:"gold",click_event:{action:"suggest_command",command:"/tick freeze"},hover_event:{action:"show_text",value:[{text:"'click!'"}]}},{text:"\n"}]
