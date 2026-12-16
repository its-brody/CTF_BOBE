
# add teams
team add Red
team modify Red color red
team add Blue
team modify Blue color blue
team modify Red friendlyFire false
team modify Blue friendlyFire false
team modify Red seeFriendlyInvisibles false
team modify Blue seeFriendlyInvisibles false

team join Red Red
team join Blue Blue

# team choosing objective
scoreboard objectives add team_chooser trigger

# create BCTF_setup
scoreboard objectives add BCTF_setup trigger

# add flags captured objective
scoreboard objectives add caps dummy "Captures"
# add dropflag scoreboard (on death)
scoreboard objectives add dropflag deathCount

# added cuz just in case players die then they respawn with the flag
scoreboard objectives add dropflag_fail_safe dummy
data modify storage death Pos set value [0.0d,0.0d,0.0d]

# add died scoreboard
scoreboard objectives add died deathCount
# add respawn timer
scoreboard objectives add respawn_timer dummy
# add a scoreboard for when players log off
scoreboard objectives add loggedout minecraft.custom:minecraft.leave_game
# animated dummy particle objective
scoreboard objectives add cw_particles dummy
# add kill your self trigger scoreboard
scoreboard objectives add KillYourself trigger
scoreboard objectives add kys_cooldown dummy
# help menu trigger
scoreboard objectives add help trigger
# add dmg_taken scoreboard (for stalemates)
scoreboard objectives add dmg_taken minecraft.custom:minecraft.damage_taken
# give stalemate timer a score of 0
scoreboard players add $stalemate_timer BCTF_setup 0
scoreboard objectives add killsorter dummy
scoreboard objectives add stalemate_end_cap_delay dummy
# set total setup number
scoreboard players set $total_setup BCTF_setup 18
# Y cords for both flags
scoreboard objectives add flagY dummy
# flag distance
scoreboard objectives add flag_distance dummy

# Kills death score objective
scoreboard objectives add gamedeaths deathCount
scoreboard objectives add gamekills playerKillCount

# add objective to drop flag (trigger)
scoreboard objectives add DropFlag trigger

# add objective hungerbar
scoreboard objectives add hungerbar food

# show everyone this tellraw
execute unless score $activegame BCTF_setup matches 1 run tellraw @a ["",{text:"\n",type:"text"},{text:"To start a CTF game type... ",color:"gold",type:"text"},{text:"/function prepare:game",italic:1b,color:"gray",click_event:{action:"suggest_command",command:"/function prepare:game"},hover_event:{action:"show_text",value:[{text:"click",italic:1b,color:"gray",type:"text"}]},type:"text"},{text:"\n",type:"text"}]

# grenade cook time so players don't blow themselves up
scoreboard objectives add grenadecook dummy

# ender pearl use objective
scoreboard objectives add ender_pearl_used minecraft.used:minecraft.ender_pearl
scoreboard objectives add ender_pearl_flag_delay dummy


# NEW GRENADE STUFF #
function sp:init

# decoy scoreboards
scoreboard objectives add decoy_placed_by_player minecraft.used:minecraft.wither_skeleton_spawn_egg
scoreboard objectives add decoy_jump_cooldown dummy
scoreboard objectives add decoy_stuck dummy
scoreboard objectives add decoy_verystuck dummy
scoreboard objectives add decoy_life dummy

# flag cord objective
scoreboard objectives add x dummy
scoreboard objectives add y dummy
scoreboard objectives add z dummy

# item give at same time objective
scoreboard objectives add ctf_items dummy

# ban item obecject
scoreboard objectives add ctf_item_bans dummy

# give compass trigger
#scoreboard objectives add Give_Compass trigger

# tp to base trigger
scoreboard objectives add TP_2_Base trigger

# set prebuilt bases to 0
scoreboard players set $prebuilt_base_blue_ID BCTF_setup 0
scoreboard players set $prebuilt_base_red_ID BCTF_setup 0

# ranking for my discord server
scoreboard objectives add bobe_ranks trigger
scoreboard objectives add bobe_troubleshoot trigger

# cap warning for when players try to cap when they dont have their flag
scoreboard objectives add cap_warning dummy