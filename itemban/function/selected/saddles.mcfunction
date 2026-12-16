# add score to baned item(S)
scoreboard players add $saddles ctf_item_bans 1
scoreboard players add $bannedtotal ctf_item_bans 1

# show tellraw screen again
function ctf_bobe:pregame/setups/item_ban_list
