# just in case there is another spread in que
schedule clear ctf_bobe:pregame/random_flag_place/tp2middle
schedule clear ctf_bobe:pregame/random_flag_place/spread

# tp to middle
execute as @a[tag=CTF_host,limit=1] run tp @s @e[type=minecraft:armor_stand,tag=hostpos,limit=1]


# remove forceload on middle of bordered world
execute as @a[tag=CTF_host,limit=1] at @s run forceload remove ~ ~
# kill armour stand that was in the center
kill @e[type=minecraft:armor_stand,tag=hostpos]
