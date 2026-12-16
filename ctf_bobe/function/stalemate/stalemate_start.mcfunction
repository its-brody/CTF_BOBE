# if adventure mode game tp everyone to their base
execute if score $adventure_on BCTF_setup matches 1 run tp @a[gamemode=!spectator,team=Red] @e[type=minecraft:area_effect_cloud,tag=redbase,limit=1]
execute if score $adventure_on BCTF_setup matches 1 run tp @a[gamemode=!spectator,team=Blue] @e[type=minecraft:area_effect_cloud,tag=bluebase,limit=1]

# reset everyones damage taken
scoreboard players reset * dmg_taken

# divide for damage taken
scoreboard players set $divide dmg_taken 10

# sound effect
execute as @a at @s run playsound minecraft:block.anvil.destroy block @s ~ ~ ~ .5 0.75
# title
title @a title ""
# subtitle
title @a subtitle ["",{text:"x ",obfuscated:1b,color:"#FCD054",type:"text"},{text:"STALEMATE BREAKER",color:"yellow",type:"text"},{text:" x",obfuscated:1b,color:"#FCD054",type:"text"}]
# tellraw


# count how many players are on teams
execute as @a[gamemode=!spectator,team=!] run scoreboard players add $total_players BCTF_setup 1


# bossbar reds damage health (seen by blue team)
bossbar add red_stalemate "-"
bossbar set minecraft:red_stalemate visible true
bossbar set minecraft:red_stalemate color yellow

execute if score $total_players BCTF_setup matches ..6 run bossbar set minecraft:red_stalemate max 100
execute if score $total_players BCTF_setup matches ..6 run scoreboard players set $red_team_dmg dmg_taken 100
execute if score $total_players BCTF_setup matches ..6 run bossbar set minecraft:red_stalemate value 100
execute if score $total_players BCTF_setup matches 7..10 run bossbar set minecraft:red_stalemate max 150
execute if score $total_players BCTF_setup matches 7..10 run scoreboard players set $red_team_dmg dmg_taken 150
execute if score $total_players BCTF_setup matches 7..10 run bossbar set minecraft:red_stalemate value 150
execute if score $total_players BCTF_setup matches 11..18 run bossbar set minecraft:red_stalemate max 250
execute if score $total_players BCTF_setup matches 11..18 run scoreboard players set $red_team_dmg dmg_taken 250
execute if score $total_players BCTF_setup matches 11..18 run bossbar set minecraft:red_stalemate value 250
execute if score $total_players BCTF_setup matches 19..25 run bossbar set minecraft:red_stalemate max 350
execute if score $total_players BCTF_setup matches 19..25 run scoreboard players set $red_team_dmg dmg_taken 350
execute if score $total_players BCTF_setup matches 19..25 run bossbar set minecraft:red_stalemate value 350
execute if score $total_players BCTF_setup matches 26.. run bossbar set minecraft:red_stalemate max 500
execute if score $total_players BCTF_setup matches 26.. run scoreboard players set $red_team_dmg dmg_taken 500
execute if score $total_players BCTF_setup matches 26.. run bossbar set minecraft:red_stalemate value 500

bossbar set minecraft:red_stalemate style notched_10
tag @a[team=Blue] add Bsee_stalemate
tag @a[gamemode=spectator] add Bsee_stalemate
bossbar set minecraft:red_stalemate players @a[tag=Bsee_stalemate]
tag @a[tag=Bsee_stalemate] remove Bsee_stalemate

# bossbar blue damage health (seen by red team)
bossbar add blue_stalemate "-"
bossbar set minecraft:blue_stalemate visible true
bossbar set minecraft:blue_stalemate color yellow

execute if score $total_players BCTF_setup matches ..6 run bossbar set minecraft:blue_stalemate max 100
execute if score $total_players BCTF_setup matches ..6 run scoreboard players set $blue_team_dmg dmg_taken 100
execute if score $total_players BCTF_setup matches ..6 run bossbar set minecraft:blue_stalemate value 100
execute if score $total_players BCTF_setup matches 7..10 run bossbar set minecraft:blue_stalemate max 150
execute if score $total_players BCTF_setup matches 7..10 run scoreboard players set $blue_team_dmg dmg_taken 150
execute if score $total_players BCTF_setup matches 7..10 run bossbar set minecraft:blue_stalemate value 150
execute if score $total_players BCTF_setup matches 11..18 run bossbar set minecraft:blue_stalemate max 250
execute if score $total_players BCTF_setup matches 11..18 run scoreboard players set $blue_team_dmg dmg_taken 250
execute if score $total_players BCTF_setup matches 11..18 run bossbar set minecraft:blue_stalemate value 250
execute if score $total_players BCTF_setup matches 19..25 run bossbar set minecraft:blue_stalemate max 350
execute if score $total_players BCTF_setup matches 19..25 run scoreboard players set $blue_team_dmg dmg_taken 350
execute if score $total_players BCTF_setup matches 19..25 run bossbar set minecraft:blue_stalemate value 350
execute if score $total_players BCTF_setup matches 26.. run bossbar set minecraft:blue_stalemate max 500
execute if score $total_players BCTF_setup matches 26.. run scoreboard players set $blue_team_dmg dmg_taken 500
execute if score $total_players BCTF_setup matches 26.. run bossbar set minecraft:blue_stalemate value 500

bossbar set minecraft:blue_stalemate style notched_10
tag @a[team=Red] add Rsee_stalemate
tag @a[gamemode=spectator] add Rsee_stalemate
bossbar set minecraft:blue_stalemate players @a[tag=Rsee_stalemate]
tag @a[tag=Rsee_stalemate] remove Rsee_stalemate

scoreboard players reset $total_players BCTF_setup


# cap delay for stale mates
scoreboard players set $delay_capping stalemate_end_cap_delay 30