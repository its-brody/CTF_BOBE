
# count down timer score
scoreboard players remove $gracetimer BCTF_setup 1
# make boss bar show progress of count down
execute store result bossbar grace value run scoreboard players get $gracetimer BCTF_setup

# turn off grace_pregame
scoreboard players set $graceon_pregame BCTF_setup 0

# change title of bossbar depending how much time is left
execute if score $gracetimer BCTF_setup matches 71999 run bossbar set grace name "Game Starts in... 60 Minutes"
execute if score $gracetimer BCTF_setup matches 70800 run bossbar set grace name "Game Starts in... 59 Minutes"
execute if score $gracetimer BCTF_setup matches 69600 run bossbar set grace name "Game Starts in... 58 Minutes"
execute if score $gracetimer BCTF_setup matches 68400 run bossbar set grace name "Game Starts in... 57 Minutes"
execute if score $gracetimer BCTF_setup matches 67200 run bossbar set grace name "Game Starts in... 56 Minutes"
execute if score $gracetimer BCTF_setup matches 66000 run bossbar set grace name "Game Starts in... 55 Minutes"
execute if score $gracetimer BCTF_setup matches 64800 run bossbar set grace name "Game Starts in... 54 Minutes"
execute if score $gracetimer BCTF_setup matches 63600 run bossbar set grace name "Game Starts in... 53 Minutes"
execute if score $gracetimer BCTF_setup matches 62400 run bossbar set grace name "Game Starts in... 52 Minutes"
execute if score $gracetimer BCTF_setup matches 61200 run bossbar set grace name "Game Starts in... 51 Minutes"
execute if score $gracetimer BCTF_setup matches 60000 run bossbar set grace name "Game Starts in... 50 Minutes"
execute if score $gracetimer BCTF_setup matches 58800 run bossbar set grace name "Game Starts in... 49 Minutes"
execute if score $gracetimer BCTF_setup matches 57600 run bossbar set grace name "Game Starts in... 48 Minutes"
execute if score $gracetimer BCTF_setup matches 56400 run bossbar set grace name "Game Starts in... 47 Minutes"
execute if score $gracetimer BCTF_setup matches 55200 run bossbar set grace name "Game Starts in... 46 Minutes"
execute if score $gracetimer BCTF_setup matches 53999 run bossbar set grace name "Game Starts in... 45 Minutes"
execute if score $gracetimer BCTF_setup matches 52800 run bossbar set grace name "Game Starts in... 44 Minutes"
execute if score $gracetimer BCTF_setup matches 51600 run bossbar set grace name "Game Starts in... 43 Minutes"
execute if score $gracetimer BCTF_setup matches 50400 run bossbar set grace name "Game Starts in... 42 Minutes"
execute if score $gracetimer BCTF_setup matches 49200 run bossbar set grace name "Game Starts in... 41 Minutes"
execute if score $gracetimer BCTF_setup matches 48000 run bossbar set grace name "Game Starts in... 40 Minutes"
execute if score $gracetimer BCTF_setup matches 46800 run bossbar set grace name "Game Starts in... 39 Minutes"
execute if score $gracetimer BCTF_setup matches 45600 run bossbar set grace name "Game Starts in... 38 Minutes"
execute if score $gracetimer BCTF_setup matches 44400 run bossbar set grace name "Game Starts in... 37 Minutes"
execute if score $gracetimer BCTF_setup matches 43200 run bossbar set grace name "Game Starts in... 36 Minutes"
execute if score $gracetimer BCTF_setup matches 42000 run bossbar set grace name "Game Starts in... 35 Minutes"
execute if score $gracetimer BCTF_setup matches 40800 run bossbar set grace name "Game Starts in... 34 Minutes"
execute if score $gracetimer BCTF_setup matches 39600 run bossbar set grace name "Game Starts in... 33 Minutes"
execute if score $gracetimer BCTF_setup matches 38400 run bossbar set grace name "Game Starts in... 32 Minutes"
execute if score $gracetimer BCTF_setup matches 37200 run bossbar set grace name "Game Starts in... 31 Minutes"
execute if score $gracetimer BCTF_setup matches 35999 run bossbar set grace name "Game Starts in... 30 Minutes"
execute if score $gracetimer BCTF_setup matches 34800 run bossbar set grace name "Game Starts in... 29 Minutes"
execute if score $gracetimer BCTF_setup matches 33600 run bossbar set grace name "Game Starts in... 28 Minutes"
execute if score $gracetimer BCTF_setup matches 32400 run bossbar set grace name "Game Starts in... 27 Minutes"
execute if score $gracetimer BCTF_setup matches 31200 run bossbar set grace name "Game Starts in... 26 Minutes"
execute if score $gracetimer BCTF_setup matches 30000 run bossbar set grace name "Game Starts in... 25 Minutes"
execute if score $gracetimer BCTF_setup matches 28800 run bossbar set grace name "Game Starts in... 24 Minutes"
execute if score $gracetimer BCTF_setup matches 27600 run bossbar set grace name "Game Starts in... 23 Minutes"
execute if score $gracetimer BCTF_setup matches 26400 run bossbar set grace name "Game Starts in... 22 Minutes"
execute if score $gracetimer BCTF_setup matches 25200 run bossbar set grace name "Game Starts in... 21 Minutes"
execute if score $gracetimer BCTF_setup matches 23999 run bossbar set grace name "Game Starts in... 20 Minutes"
execute if score $gracetimer BCTF_setup matches 22800 run bossbar set grace name "Game Starts in... 19 Minutes"
execute if score $gracetimer BCTF_setup matches 21600 run bossbar set grace name "Game Starts in... 18 Minutes"
execute if score $gracetimer BCTF_setup matches 20400 run bossbar set grace name "Game Starts in... 17 Minutes"
execute if score $gracetimer BCTF_setup matches 19200 run bossbar set grace name "Game Starts in... 16 Minutes"
execute if score $gracetimer BCTF_setup matches 18000 run bossbar set grace name "Game Starts in... 15 Minutes"
execute if score $gracetimer BCTF_setup matches 16800 run bossbar set grace name "Game Starts in... 14 Minutes"
execute if score $gracetimer BCTF_setup matches 15600 run bossbar set grace name "Game Starts in... 13 Minutes"
execute if score $gracetimer BCTF_setup matches 14400 run bossbar set grace name "Game Starts in... 12 Minutes"
execute if score $gracetimer BCTF_setup matches 13200 run bossbar set grace name "Game Starts in... 11 Minutes"
execute if score $gracetimer BCTF_setup matches 11999 run bossbar set grace name "Game Starts in... 10 Minutes"
execute if score $gracetimer BCTF_setup matches 10800 run bossbar set grace name "Game Starts in... 9 Minutes"
execute if score $gracetimer BCTF_setup matches 9600 run bossbar set grace name "Game Starts in... 8 Minutes"
execute if score $gracetimer BCTF_setup matches 8400 run bossbar set grace name "Game Starts in... 7 Minutes"
execute if score $gracetimer BCTF_setup matches 7200 run bossbar set grace name "Game Starts in... 6 Minutes"
execute if score $gracetimer BCTF_setup matches 5999 run bossbar set grace name "Game Starts in... 5 Minutes"
execute if score $gracetimer BCTF_setup matches 4800 run bossbar set grace name "Game Starts in... 4 Minutes"
execute if score $gracetimer BCTF_setup matches 3600 run bossbar set grace name "Game Starts in... 3 Minutes"
execute if score $gracetimer BCTF_setup matches 2400 run bossbar set grace name "Game Starts in... 2 Minutes"
execute if score $gracetimer BCTF_setup matches 1200 run bossbar set grace name "Game Starts in... 1 Minute"
execute if score $gracetimer BCTF_setup matches 600 run bossbar set grace name "Game Starts in... 30 Seconds"
execute if score $gracetimer BCTF_setup matches 300 run bossbar set grace name "Game Starts in... 15 Seconds"
execute if score $gracetimer BCTF_setup matches 200 run bossbar set grace name "Game Starts in... 10 Seconds"
execute if score $gracetimer BCTF_setup matches 100 run bossbar set grace name "Game Starts in... 5 Seconds"
execute if score $gracetimer BCTF_setup matches 80 run bossbar set grace name "Game Starts in... 4 Seconds"
execute if score $gracetimer BCTF_setup matches 60 run bossbar set grace name "Game Starts in... 3 Seconds"
execute if score $gracetimer BCTF_setup matches 40 run bossbar set grace name "Game Starts in... 2 Seconds"
execute if score $gracetimer BCTF_setup matches 20 run bossbar set grace name "Game Starts in... 1 Second"


# if stay at base during grace is selected run this
execute if score $grace_explore_on BCTF_setup matches 0 run function ctf_bobe:pregame/grace_explore_off

# if explore during grace is selected run this
execute if score $grace_explore_on BCTF_setup matches 1 run function ctf_bobe:pregame/grace_explore_on



# if adventure mode game tp everyone to their base
execute if score $gracetimer BCTF_setup matches ..0 if score $adventure_on BCTF_setup matches 1 run tp @a[gamemode=!spectator,team=Red] @e[type=minecraft:area_effect_cloud,tag=redbase,limit=1]
execute if score $gracetimer BCTF_setup matches ..0 if score $adventure_on BCTF_setup matches 1 run tp @a[gamemode=!spectator,team=Blue] @e[type=minecraft:area_effect_cloud,tag=bluebase,limit=1]

# in survival give players option to tp to their base
execute if score $gracetimer BCTF_setup matches ..0 if score $adventure_on BCTF_setup matches 0 run schedule function ctf_bobe:grace_tp_option 3s

# once the timer is up run startgame function
execute if score $gracetimer BCTF_setup matches ..0 run function ctf_bobe:startgame
#when timer is up remove bossbar
execute if score $gracetimer BCTF_setup matches ..0 run bossbar remove minecraft:grace
# reset graceon score (because it is now off)
execute if score $gracetimer BCTF_setup matches ..0 run scoreboard players reset $graceon BCTF_setup
