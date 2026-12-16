# if players hold both of the flag for a total of 2:30 minutes start stalemate
execute if entity @a[tag=HasRedFlag] if entity @a[tag=HasBlueFlag] if score $stalemate_timer BCTF_setup matches 0..2999 run scoreboard players add $stalemate_timer BCTF_setup 1
# if neither flags have been taken and the timer is above 1, then set it back to 0
execute unless entity @e[type=minecraft:armor_stand,tag=DroppedRedFlag] unless entity @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] if score $stalemate_timer BCTF_setup matches 1..2999 run scoreboard players set $stalemate_timer BCTF_setup 0
# start stale mate
execute if score $stalemate_timer BCTF_setup matches 2999 run function ctf_bobe:stalemate/stalemate_start
execute if score $stalemate_timer BCTF_setup matches 3000 run function ctf_bobe:stalemate/stalemate