execute as @a[team=!] if score @s killsorter = $max killsorter run tellraw @a ["",{text:"   Kills: ",color:"gray",type:"text"},{score:{name:"@s",objective:"gamekills"},color:"#E17975",type:"score"},{text:"      ",type:"text"},{text:"Deaths: ",color:"gray",type:"text"},{score:{name:"@s",objective:"gamedeaths"},color:"#E17975",type:"score"},{text:"   ",type:"text"},{selector:"@s",type:"selector"}]

scoreboard players set $continue killsorter 0
execute as @a[team=!] if score @s killsorter < $max killsorter run scoreboard players set $continue killsorter 1
scoreboard players add @a[team=!] killsorter 1
execute if score $continue killsorter matches 1 run function ctf_bobe:endscore
