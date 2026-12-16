# player from a game logs back into the server to remove all possible data he had on him from the game

tag @s remove CTF_host
tag @s remove HasRedFlag
tag @s remove HasBlueFlag
tag @s remove flagplacer
tag @s remove redchest
tag @s remove bluechest
tag @s remove BlueCappedFlag
tag @s remove RedCappedFlag

team leave @s

scoreboard players reset @s team_chooser
scoreboard players reset @s BCTF_setup
scoreboard players reset @s dropflag
scoreboard players reset @s died
scoreboard players reset @s loggedout
scoreboard players reset @s KillYourself
scoreboard players reset @s gamedeaths
scoreboard players reset @s gamekills

tag @s remove Rflag_helmet
tag @s remove Bflag_helmet

# items
clear @s #minecraft:all[minecraft:custom_data={ctf:"game"}]
