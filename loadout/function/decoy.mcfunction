# give selected item(S)
scoreboard players add $decoy ctf_items 1
scoreboard players add $giving_items ctf_items 1

# show tellraw screen again
function ctf_bobe:pregame/setups/item_list



# if selected when a team caps the opposite team gets replenished
scoreboard players set $cap_decoy ctf_items 1
