# check to see if first flag is far enough from the middle of border
#execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 6000000
#execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 100 unless entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..30] run schedule function ctf_bobe:pregame/random_flag_place/2 10t replace
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 250 unless entity @e[type=minecraft:armor_stand,distance=..75,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/2 10t replace
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 500 unless entity @e[type=minecraft:armor_stand,distance=..100,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/2 10t replace
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 1000 unless entity @e[type=minecraft:armor_stand,distance=..225,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/2 10t replace
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 2500 unless entity @e[type=minecraft:armor_stand,distance=..625,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/2 10t replace
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 5000 unless entity @e[type=minecraft:armor_stand,distance=..1225,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/2 10t replace
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 10000 unless entity @e[type=minecraft:armor_stand,distance=..2475,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/2 10t replace

schedule function ctf_bobe:pregame/random_flag_place/1 30t replace


