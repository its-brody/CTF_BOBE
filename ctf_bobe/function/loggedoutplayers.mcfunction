# remove tags from users logging back in
tag @s remove HasRedFlag
tag @s remove HasBlueFlag
tag @s remove CTF_host

tag @s add just_dropped_flag


# if they come back to the game and the game is over they get kicked from their team
execute unless score $activegame BCTF_setup matches 1 unless score $initiate BCTF_setup matches 1 unless entity @a[tag=CTF_host] run team leave @s