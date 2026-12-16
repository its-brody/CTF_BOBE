# tp host to middle of world border
execute as @a[tag=CTF_host,limit=1] run tp @s @e[type=minecraft:armor_stand,tag=hostpos,limit=1]

# spread host again
schedule function ctf_bobe:pregame/random_flag_place/spread 20t replace

# try to find a spot for blue flag again
schedule function ctf_bobe:pregame/random_flag_place/3 35t replace


# to make sure prompt doesn't show up whilst searching
scoreboard players set $30secTimer BCTF_setup 4