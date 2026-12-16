
# reset and turn off stale mate

scoreboard players set $stalemate_timer BCTF_setup 0

bossbar remove red_stalemate
bossbar remove blue_stalemate

scoreboard players set $red_team_dmg dmg_taken 100
scoreboard players set $blue_team_dmg dmg_taken 100

# reset these timers stalemate timers
scoreboard players reset $stalemate_dmg_both BCTF_setup
scoreboard players reset $the_stalemate_ender BCTF_setup