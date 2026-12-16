# give selected item(S)
scoreboard players add $bridge_egg ctf_items 1
scoreboard players add $giving_items ctf_items 1

# show tellraw screen again
function ctf_bobe:pregame/setups/item_list

# turn on system
scoreboard players set bridge_eggs_on BCTF_setup 1
