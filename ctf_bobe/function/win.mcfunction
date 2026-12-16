
# add up team scores
scoreboard players set $RedKills gamekills 0
scoreboard players set $RedDeaths gamedeaths 0
scoreboard players set $BlueKills gamekills 0
scoreboard players set $BlueDeaths gamedeaths 0
execute as @a[team=Red] run scoreboard players operation $RedKills gamekills += @s gamekills
execute as @a[team=Red] run scoreboard players operation $RedDeaths gamedeaths += @s gamedeaths
execute as @a[team=Blue] run scoreboard players operation $BlueKills gamekills += @s gamekills
execute as @a[team=Blue] run scoreboard players operation $BlueDeaths gamedeaths += @s gamedeaths

# tellraw win
#tellraw @a ["",{"text":"\n"},{"text":"\n"},{"text":"\n"},{"text":"                         "},{"text":"Flags Captured","color":"gray"},{"text":"\n"},{"text":"                        "},{"text":"Blue: ","color":"blue"},{"score":{"name":"Blue","objective":"caps"},"color":"#7E79D2"},{"text":"      "},{"text":"Red: ","color":"red"},{"score":{"name":"Red","objective":"caps"},"color":"#E37B78"},{"text":"\n"},{"text":"\n"},{"text":"---------------PLAYER SCORES---------------","bold":true,"color":"gray"}]
tellraw @a ["","\n","\n",{text:"TEAM SCORES--------------------",color:"gray",type:"text"},"\n","\n",{text:"Caps: ",bold:1b,color:"red",type:"text"},{score:{name:"Red",objective:"caps"},color:"gray",type:"score"},{text:"/",color:"dark_gray",type:"text"},{score:{name:"$flags2win",objective:"BCTF_setup"},color:"gray",type:"score"},{text:"   Kills: ",bold:1b,color:"red",type:"text"},{score:{name:"$RedKills",objective:"gamekills"},color:"gray",type:"score"},{text:"   Deaths: ",bold:1b,color:"red",type:"text"},{score:{name:"$RedDeaths",objective:"gamedeaths"},color:"gray",type:"score"},"\n","\n",{text:"Caps: ",bold:1b,color:"blue",type:"text"},{score:{name:"Blue",objective:"caps"},color:"gray",type:"score"},{text:"/",color:"dark_gray",type:"text"},{score:{name:"$flags2win",objective:"BCTF_setup"},color:"gray",type:"score"},{text:"   Kills: ",bold:1b,color:"blue",type:"text"},{score:{name:"$BlueKills",objective:"gamekills"},color:"gray",type:"score"},{text:"   Deaths: ",bold:1b,color:"blue",type:"text"},{score:{name:"$BlueDeaths",objective:"gamedeaths"},color:"gray",type:"score"},"\n","\n",{text:"PLAYER SCORES------------------",color:"gray",type:"text"}]

# scoreboard display in order shtuff
execute as @a run scoreboard players operation @s killsorter = @s gamekills
execute as @a run scoreboard players operation $max killsorter > @s gamekills
function ctf_bobe:endscore



# BLUE WINS
# blue firwork win
execute if score Blue caps = $flags2win BCTF_setup at @e[type=minecraft:area_effect_cloud,tag=bluebase] run summon minecraft:firework_rocket ~ ~10 ~ {LifeTime:32,FireworksItem:{id:"minecraft:firework_rocket",components:{"minecraft:fireworks":{explosions:[{shape:"small_ball",has_trail:1b,colors:[I;3357439],fade_colors:[I;16777215]},{shape:"star",has_twinkle:1b,has_trail:1b,colors:[I;16772874],fade_colors:[I;16777215]},{shape:"burst",has_twinkle:1b,colors:[I;6082303],fade_colors:[I;16777215]},{shape:"large_ball",colors:[I;6060031],fade_colors:[I;16777215]}]}},count:1}}
# title
execute if score Blue caps = $flags2win BCTF_setup run title @a title {text:"BLUE WINS!",bold:1b,color:"blue",type:"text"}
# win sound
execute if score Blue caps = $flags2win BCTF_setup as @a[team=Blue] at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 0.85
# lose sound for opposite team
execute if score Blue caps = $flags2win BCTF_setup as @a[team=Red] at @s run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 1 0.8


# RED WINS
# red firework win
execute if score Red caps = $flags2win BCTF_setup at @e[type=minecraft:area_effect_cloud,tag=redbase] run summon minecraft:firework_rocket ~ ~1 ~ {LifeTime:32,FireworksItem:{id:"minecraft:firework_rocket",components:{"minecraft:fireworks":{explosions:[{shape:"small_ball",has_trail:1b,colors:[I;16720161],fade_colors:[I;16777215]},{shape:"star",has_twinkle:1b,has_trail:1b,colors:[I;16772874],fade_colors:[I;16777215]},{shape:"burst",has_twinkle:1b,colors:[I;16749655],fade_colors:[I;16777215]},{shape:"large_ball",colors:[I;16743705],fade_colors:[I;16777215]}]}},count:1}}
# title
execute if score Red caps = $flags2win BCTF_setup run title @a title {text:"RED WINS!",bold:1b,color:"red",type:"text"}
# win sound
execute if score Red caps = $flags2win BCTF_setup as @a[team=Red] at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 0.85
# lose sound for opposite team
execute if score Red caps = $flags2win BCTF_setup as @a[team=Blue] at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 0.85

# reset players spawn point to where ever they were at the end of the game
execute as @a at @s run spawnpoint @s ~ ~ ~

# turn the game off
function ctf_bobe:turnoff

# show everyone this tellraw
execute unless score $activegame BCTF_setup matches 1 run tellraw @a ["",{text:"\n",type:"text"},{text:"To start a CTF game type... ",color:"gold",type:"text"},{text:"/function prepare:game",italic:1b,color:"gray",click_event:{action:"suggest_command",command:"/function prepare:game"},hover_event:{action:"show_text",value:[{text:"click",italic:1b,color:"gray",type:"text"}]},type:"text"},{text:"\n",type:"text"}]
