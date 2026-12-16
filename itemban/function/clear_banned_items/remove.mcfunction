# if item was chosen to be banned then remove it

execute if score $bows ctf_item_bans matches 1 run function itemban:clear_banned_items/bows
execute if score $saddles ctf_item_bans matches 1 run function itemban:clear_banned_items/saddles
execute if score $shields ctf_item_bans matches 1 run function itemban:clear_banned_items/shields
execute if score $axes ctf_item_bans matches 1 run function itemban:clear_banned_items/axes
execute if score $elytra ctf_item_bans matches 1 run function itemban:clear_banned_items/elytra
execute if score $trident ctf_item_bans matches 1 run function itemban:clear_banned_items/trident
execute if score $totem ctf_item_bans matches 1 run function itemban:clear_banned_items/totem
execute if score $leather ctf_item_bans matches 1 run function itemban:clear_banned_items/leather
execute if score $copper ctf_item_bans matches 1 run function itemban:clear_banned_items/copper
execute if score $gold ctf_item_bans matches 1 run function itemban:clear_banned_items/gold
execute if score $iron ctf_item_bans matches 1 run function itemban:clear_banned_items/iron
execute if score $diamond ctf_item_bans matches 1 run function itemban:clear_banned_items/diamond
execute if score $netherite ctf_item_bans matches 1 run function itemban:clear_banned_items/netherite
execute if score $boats ctf_item_bans matches 1 run function itemban:clear_banned_items/boats

