function ctf_bobe:turnoff

scoreboard objectives remove BCTF_setup
scoreboard objectives remove caps
scoreboard objectives remove ctf_items
scoreboard objectives remove ctf_item_bans
scoreboard objectives remove cw_particles
scoreboard objectives remove died
scoreboard objectives remove dropflag
scoreboard objectives remove gamedeaths
scoreboard objectives remove gamekills
scoreboard objectives remove grenadecook
scoreboard objectives remove hungerbar
scoreboard objectives remove KillYourself
scoreboard objectives remove loggedout
scoreboard objectives remove team_chooser
scoreboard objectives remove x
scoreboard objectives remove y
scoreboard objectives remove z
scoreboard objectives remove respawn_timer
scoreboard objectives remove kys_cooldown
scoreboard objectives remove visfix
scoreboard objectives remove dmg_taken
scoreboard objectives remove killsorter
scoreboard objectives remove flagY
scoreboard objectives remove flag_distance
scoreboard objectives remove DropFlag
scoreboard objectives remove TP_2_Base
scoreboard objectives remove help
scoreboard objectives remove Give_Compass
scoreboard objectives remove ender_pearl_flag_delay
scoreboard objectives remove ender_pearl_used
scoreboard objectives remove dropflag_fail_safe
scoreboard objectives remove bobe_ranks
scoreboard objectives remove cap_warning
scoreboard objectives remove decoy_placed_by_player
scoreboard objectives remove decoy_jump_cooldown
scoreboard objectives remove decoy_stuck
scoreboard objectives remove decoy_verystuck
scoreboard objectives remove decoy_life
scoreboard objectives remove stalemate_end_cap_delay


tag @a remove CTF_host
tag @a remove HasRedFlag
tag @a remove HasBlueFlag
tag @a remove flagplacer
tag @a remove redchest
tag @a remove bluechest
tag @a remove BlueCappedFlag
tag @a remove RedCappedFlag




tellraw @a ["","\n",{text:"_BOBE's CTF: UNINSTALLED",underlined:1b,color:"red",type:"text"},"\n","\n",{text:"Turn this CTF datapack back on by typing... ",color:"gold",type:"text"},"\n",{text:'/datapack enable "file/BOBEs CTF.zip"',italic:1b,color:"gray",click_event:{action:"suggest_command",command:'/datapack enable "file/BOBEs CTF.zip"'},hover_event:{action:"show_text",value:[{text:"'click'",color:"gray",type:"text"}]},type:"text"},"\n"]

#clear all effects
effect clear @a

datapack disable "file/BOBEs CTF.zip"
