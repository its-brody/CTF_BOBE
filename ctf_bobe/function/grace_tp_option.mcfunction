scoreboard players enable @a[gamemode=!spectator,team=!] TP_2_Base

tellraw @a[gamemode=!spectator,team=!] ["","\n",{text:"Game has Started! Capture ",color:"gold",type:"text"},{score:{name:"$flags2win",objective:"BCTF_setup"},bold:1b,color:"gray",type:"score"},{text:" Flag(s) to win!",color:"gold",type:"text"},"\n","\n",{text:"Teleport back to your base? ",color:"gray",type:"text"},{text:"[CLICK]",bold:1b,color:"aqua",click_event:{action:"run_command",command:"/trigger TP_2_Base set 1"},hover_event:{action:"show_text",value:[{text:"'click'",italic:1b,color:"gray",type:"text"}]},type:"text"},"\n",{text:"* expires in 1 min *",italic:1b,color:"dark_gray",type:"text"},"\n"]

# dont let players use the tp anymore
schedule function ctf_bobe:end_grace_tp_option 60s