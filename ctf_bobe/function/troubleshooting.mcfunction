scoreboard objectives add troubleshoot dummy

execute store result score BlueFlagDropBossBarMax troubleshoot run bossbar get minecraft:blueflagreset max
execute store result score BlueFlagDropBossBarValue troubleshoot run bossbar get minecraft:blueflagreset value
execute store result score RedFlagDropBossBarMax troubleshoot run bossbar get minecraft:redflagreset max
execute store result score RedFlagDropBossBarValue troubleshoot run bossbar get minecraft:redflagreset value
execute store result score BlueDropTimerValue troubleshoot run scoreboard players get $blueflagdroptimer BCTF_setup
execute store result score RedDropTimerValue troubleshoot run scoreboard players get $redflagdroptimer BCTF_setup

tellraw _BOBE ["",{text:"Blue Boss Bar: ",color:"blue",type:"text"},{score:{name:"BlueFlagDropBossBarValue",objective:"troubleshoot"},color:"gray",type:"score"},{text:" / ",color:"dark_gray",type:"text"},{score:{name:"BlueFlagDropBossBarMax",objective:"troubleshoot"},color:"gray",type:"score"},"\n",{text:"Blue Drop Time Score: ",color:"blue",type:"text"},{score:{name:"BlueDropTimerValue",objective:"troubleshoot"},color:"gray",type:"score"},"\n"]
tellraw _BOBE ["",{text:"Red Boss Bar: ",color:"red",type:"text"},{score:{name:"RedFlagDropBossBarValue",objective:"troubleshoot"},color:"gray",type:"score"},{text:" / ",color:"dark_gray",type:"text"},{score:{name:"RedFlagDropBossBarMax",objective:"troubleshoot"},color:"gray",type:"score"},"\n",{text:"Red Drop Time Score: ",color:"red",type:"text"},{score:{name:"RedDropTimerValue",objective:"troubleshoot"},color:"gray",type:"score"},"\n"]

tellraw _BOBE ["",{text:"HasRedFlag:",color:"gray",type:"text"},{selector:"@a[tag=HasRedFlag]",type:"selector"},"\n",{text:"HasBlueFlag:",color:"gray",type:"text"},{selector:"@a[tag=HasBlueFlag]",type:"selector"}]
tellraw _BOBE ["",{text:"Just Dropped Flag Tag:",color:"gray",type:"text"},{selector:"@a[tag=just_dropped_flag]",type:"selector"},"\n",{text:"(tags should be empty)",italic:1b,color:"dark_gray",type:"text"}]

scoreboard players reset @a[scores={bobe_troubleshoot=1..}] bobe_troubleshoot