

execute unless score $activegame BCTF_setup matches 1 run tag @s add CTF_host
execute unless score $activegame BCTF_setup matches 1 run gamemode creative @s
execute unless score $activegame BCTF_setup matches 1 run tellraw @s ["",{text:"\n",type:"text"},{text:"\n",type:"text"},{text:"\n",type:"text"},{text:"Click ",color:"gray",type:"text"},{text:"Here",underlined:1b,color:"aqua",click_event:{action:"run_command",command:"/trigger BCTF_setup set 1000"},hover_event:{action:"show_text",value:[{text:"Setup the game?",color:"gray",type:"text"}]},type:"text"},{text:" to prepare a Capture the Flag game.",color:"gray",type:"text"},{text:" 1",obfuscated:1b,color:"gold",type:"text"},{text:"\n",type:"text"},{text:"\n",type:"text"},{text:"\n",type:"text"}]
execute if score $activegame BCTF_setup matches 1 run tellraw @s {text:"A game is already going.",color:"red",type:"text"}

# set these so the items display as 0 when looking at the item menu
scoreboard players add $leather_armour ctf_items 0
scoreboard players add $iron_armour ctf_items 0
scoreboard players add $diamond_armour ctf_items 0
scoreboard players add $wood_sword ctf_items 0
scoreboard players add $stone_sword ctf_items 0
scoreboard players add $iron_sword ctf_items 0
scoreboard players add $diamond_sword ctf_items 0
scoreboard players add $netherite_sword ctf_items 0
scoreboard players add $unbreaking_bow ctf_items 0
scoreboard players add $infinity_bow ctf_items 0
scoreboard players add $punch_bow ctf_items 0
scoreboard players add $arrows ctf_items 0
scoreboard players add $pickaxe ctf_items 0
scoreboard players add $axe ctf_items 0
scoreboard players add $shovel ctf_items 0
scoreboard players add $shield ctf_items 0
scoreboard players add $end_chest ctf_items 0
scoreboard players add $swordsmen ctf_items 0
scoreboard players add $bowmen ctf_items 0
scoreboard players add $sentry ctf_items 0
scoreboard players add $landmine ctf_items 0
scoreboard players add $tnt ctf_items 0
scoreboard players add $grenade ctf_items 0
scoreboard players add $ender_pearl ctf_items 0

# set these so BAN items display 0 when looking at the ban list
scoreboard players set $bows ctf_item_bans 0
scoreboard players set $saddles ctf_item_bans 0
scoreboard players set $shields ctf_item_bans 0
scoreboard players set $axes ctf_item_bans 0
scoreboard players set $elytra ctf_item_bans 0
scoreboard players set $trident ctf_item_bans 0
scoreboard players set $totem ctf_item_bans 0
scoreboard players set $leather ctf_item_bans 0
scoreboard players set $copper ctf_item_bans 0
scoreboard players set $gold ctf_item_bans 0
scoreboard players set $iron ctf_item_bans 0
scoreboard players set $diamond ctf_item_bans 0
scoreboard players set $netherite ctf_item_bans 0

# set grace to default mode
scoreboard players set $grace_explore_on BCTF_setup 1