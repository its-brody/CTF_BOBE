# place blue flag UNLESS its too close to red and UNLESS to close to middle
execute if score $world_size BCTF_setup matches 6000000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=..350,tag=redbase] unless entity @e[type=minecraft:armor_stand,distance=..150,tag=hostpos,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["flag","blue"]}
execute if score $world_size BCTF_setup matches 100 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=..45,tag=redbase] unless entity @e[type=minecraft:armor_stand,distance=..20,tag=hostpos,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["flag","blue"]}
execute if score $world_size BCTF_setup matches 250 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=..125,tag=redbase] unless entity @e[type=minecraft:armor_stand,distance=..75,tag=hostpos,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["flag","blue"]}
execute if score $world_size BCTF_setup matches 500 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=..200,tag=redbase] unless entity @e[type=minecraft:armor_stand,distance=..100,tag=hostpos,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["flag","blue"]}
execute if score $world_size BCTF_setup matches 1000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=..450,tag=redbase] unless entity @e[type=minecraft:armor_stand,distance=..225,tag=hostpos,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["flag","blue"]}
execute if score $world_size BCTF_setup matches 2500 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=..1250,tag=redbase] unless entity @e[type=minecraft:armor_stand,distance=..625,tag=hostpos,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["flag","blue"]}
execute if score $world_size BCTF_setup matches 5000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=..2450,tag=redbase] unless entity @e[type=minecraft:armor_stand,distance=..1225,tag=hostpos,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["flag","blue"]}
execute if score $world_size BCTF_setup matches 10000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=..4950,tag=redbase] unless entity @e[type=minecraft:armor_stand,distance=..2475,tag=hostpos,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["flag","blue"]}



# if too close to enemy base find again
execute if score $world_size BCTF_setup matches 6000000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=350..,tag=redbase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 100 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=45..,tag=redbase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 250 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=150..,tag=redbase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 500 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=250..,tag=redbase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 1000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=500..,tag=redbase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 2500 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=1250..,tag=redbase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 5000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=2450..,tag=redbase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 10000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:area_effect_cloud,distance=4950..,tag=redbase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace

# if too close to middle find again
execute if score $world_size BCTF_setup matches 6000000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:armor_stand,distance=150..,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 100 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:armor_stand,distance=20..,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 250 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:armor_stand,distance=75..,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 500 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:armor_stand,distance=100..,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 1000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:armor_stand,distance=225..,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 2500 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:armor_stand,distance=625..,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 5000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:armor_stand,distance=1225..,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
execute if score $world_size BCTF_setup matches 10000 as @a[tag=CTF_host,limit=1] at @s unless entity @e[type=minecraft:armor_stand,distance=2475..,tag=hostpos,limit=1] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace



# if red flag IS too close tp back to middle of world again (unless blue has been placed already)
#execute if score $world_size BCTF_setup matches 6000000 as @a[tag=CTF_host,limit=1] at @s if entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..350] unless entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
#execute if score $world_size BCTF_setup matches 100 as @a[tag=CTF_host,limit=1] at @s if entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..45] unless entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
#execute if score $world_size BCTF_setup matches 250 as @a[tag=CTF_host,limit=1] at @s if entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..125] unless entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
#execute if score $world_size BCTF_setup matches 500 as @a[tag=CTF_host,limit=1] at @s if entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..200] unless entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
#execute if score $world_size BCTF_setup matches 1000 as @a[tag=CTF_host,limit=1] at @s if entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..450] unless entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
#execute if score $world_size BCTF_setup matches 2500 as @a[tag=CTF_host,limit=1] at @s if entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..1250] unless entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
#execute if score $world_size BCTF_setup matches 5000 as @a[tag=CTF_host,limit=1] at @s if entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..2450] unless entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
#execute if score $world_size BCTF_setup matches 10000 as @a[tag=CTF_host,limit=1] at @s if entity @e[type=armor_stand,tag=hostpos,limit=1,distance=..4950] unless entity @e[type=minecraft:area_effect_cloud,tag=bluebase] run schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace

# Blue flag has been placed if this triggers. So carry on to complete task (delayed)
schedule function ctf_bobe:pregame/random_flag_place/done_check 35t
