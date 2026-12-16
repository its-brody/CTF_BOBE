schedule clear ctf_bobe:pregame/random_flag_place/1

# place red flag
execute as @a[tag=CTF_host,limit=1] at @s run summon minecraft:marker ~ ~ ~ {Tags:["flag","red"]}

# tp host to middle of world border then spread them again
schedule function ctf_bobe:pregame/random_flag_place/tp2middle 20t replace
