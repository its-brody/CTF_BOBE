# randomize team

team join Red @r[tag=!notplaying,team=]
team join Blue @r[tag=!notplaying,team=]

execute if entity @a[tag=!notplaying,team=] run function ctf_bobe:pregame/random_teams_repeat
