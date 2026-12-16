# tp host into middle of world border
tp @a[tag=CTF_host,limit=1] @e[type=minecraft:armor_stand,tag=hostpos,limit=1]

# spread him
function ctf_bobe:pregame/random_flag_place/spread

# check if red flag place is far enough from the center of border
schedule function ctf_bobe:pregame/random_flag_place/check_red_2_close_2_middle 30t replace

# host places red flag
#schedule function ctf_bobe:pregame/random_flag_place/2 30t replace
