# if they havnt been tagged yet set their score to 600
execute if entity @s[tag=!cap_msg_delay] run scoreboard players set @s cap_warning 600

# no tag then send them msg
execute if entity @s[tag=!cap_msg_delay] run tellraw @p ["","\n",{text:"1 ",obfuscated:1b,color:"gold",type:"text"},{text:"Hey ",color:"#C78585",type:"text"},{selector:"@s",type:"selector"},{text:", you must have your flag to capture theirs!",color:"#C78585",type:"text"},{text:" 1",obfuscated:1b,color:"gold",type:"text"},"\n"]

# tag them
tag @s add cap_msg_delay
