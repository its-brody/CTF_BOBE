# randomize team

tellraw @s ["\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"]
execute at @s run playsound minecraft:block.bone_block.break master @a ~ ~ ~ 1 0
team leave @a

function ctf_bobe:pregame/random_teams_repeat

# count teams
scoreboard players set $red_count BCTF_setup 0
scoreboard players set $blue_count BCTF_setup 0
execute as @a[team=Red] run scoreboard players add $red_count BCTF_setup 1
execute as @a[team=Blue] run scoreboard players add $blue_count BCTF_setup 1

tellraw @s ["",{text:"Red Team: ",color:"#D28784",type:"text"},{text:"(",color:"red",type:"text"},{score:{name:"$red_count",objective:"BCTF_setup"},color:"red",type:"score"},{text:") ",color:"red",type:"text"},{selector:"@a[team=Red]",type:"selector"},"\n",{text:"Blue Team: ",color:"#9592D3",type:"text"},{text:"(",color:"blue",type:"text"},{score:{name:"$blue_count",objective:"BCTF_setup"},color:"blue",type:"score"},{text:") ",color:"blue",type:"text"},{selector:"@a[team=Blue]",type:"selector"},"\n","\n",{text:"[Randomize Again]",color:"light_purple",click_event:{action:"run_command",command:"/trigger BCTF_setup set 13"},hover_event:{action:"show_text",value:[{text:"Randomize teams again?",color:"gray",type:"text"}]},type:"text"},"        ",{text:"[Confirm Teams]",color:"green",click_event:{action:"run_command",command:"/trigger BCTF_setup set 14"},hover_event:{action:"show_text",value:[{text:"Teams are set!",color:"gray",type:"text"}]},type:"text"}]

# reset score (its only used for this display so we dont need to see it again)
scoreboard players reset $red_count BCTF_setup
scoreboard players reset $blue_count BCTF_setup



# set what prompt is active
scoreboard players set $current_prompt BCTF_setup 1207