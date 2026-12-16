
# if stay at base during grace is selected run this
execute if score $grace_explore_on BCTF_setup matches 0 run function ctf_bobe:pregame/grace_explore_off

# if explore during grace is selected run this
execute if score $grace_explore_on BCTF_setup matches 1 run function ctf_bobe:pregame/grace_explore_on

say test