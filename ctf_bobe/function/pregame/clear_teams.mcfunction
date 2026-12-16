
# reset players team and prompt to join one again

team leave @a

execute as @a at @s run playsound minecraft:block.bone_block.break master @s ~ ~ ~ 1 0

tellraw @a ["\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"]
scoreboard players enable @a team_chooser
tellraw @a ["",{text:"                             ",type:"text"},{text:"Reset Teams",color:"red",type:"text"}]
tellraw @a ["",{text:"\n",type:"text"},{text:" * ",color:"gold",type:"text"},{text:"Choose what team you would like to be on... ",color:"gray",type:"text"},{text:"click one",italic:1b,color:"gray",type:"text"},{text:"\n",type:"text"},{text:"\n",type:"text"},{text:"            ",type:"text"},{text:"            ",type:"text"},{text:"[Red]",color:"red",click_event:{action:"run_command",command:"/trigger team_chooser set 1"},type:"text"},{text:"            ",type:"text"},{text:"[Blue]",color:"blue",click_event:{action:"run_command",command:"/trigger team_chooser set 2"},type:"text"},{text:"\n",type:"text"}]
execute as @a[tag=CTF_host] run tellraw @s ["",{text:"           ",type:"text"},{text:" ",type:"text"},{text:"[Clear All Teams]",color:"light_purple",click_event:{action:"run_command",command:"/trigger BCTF_setup set 12"},hover_event:{action:"show_text",value:[{text:"Remove all players from teams",type:"text"},{text:"\n",type:"text"},{text:" so they can try again.",type:"text"}]},type:"text"},{text:"        ",type:"text"},{text:"[Continue Setup]",color:"green",click_event:{action:"run_command",command:"/trigger BCTF_setup set 14"},hover_event:{action:"show_text",value:[{text:"Happy with the teams? Continue...",type:"text"}]},type:"text"},{text:"\n",type:"text"}]
