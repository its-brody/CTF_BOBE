# give selected item(S)
scoreboard players add $grenade ctf_items 1
scoreboard players add $giving_items ctf_items 1

# show tellraw screen again
function ctf_bobe:pregame/setups/item_list


# if selected when a team caps the opposite team gets replenished
scoreboard players set $cap_grenade ctf_items 1
