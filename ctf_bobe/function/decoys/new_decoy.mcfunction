
# give @p wither_skeleton_spawn_egg[can_place_on=[{blocks:"#minecraft:all"}],entity_data={id:"minecraft:mannequin",PersistenceRequired:1b,Health:10f,Tags:["decoy","new_spawn"],attributes:[{id:"minecraft:max_health",base:10}]},custom_model_data={floats:[1]},custom_name={"bold":true,"color":"yellow","italic":false,"text":"Decoy"},lore=[{"color":"gray","italic":false,"text":"Place a running Decoy of yourself"}],minecraft:tooltip_display={hidden_components:["minecraft:can_place_on"]}]


# particles
particle minecraft:cloud ~ ~ ~ 0 .75 0 .033 20 normal
particle minecraft:smoke ~ ~ ~ 0 .75 0 .033 50 normal

# put player skin on mannequin and face same way + give it step height
data modify entity @s profile.id set from entity @a[scores={decoy_placed_by_player=1..},limit=1] UUID
execute rotated as @a[scores={decoy_placed_by_player=1..},limit=1] run rotate @s ~ 0
attribute @s step_height base set 1
data merge entity @s {CustomNameVisible:0b}

# give it armor/weps
item replace entity @s weapon.mainhand from entity @r[distance=5..] weapon.mainhand
item replace entity @s weapon.offhand from entity @r[distance=5..] weapon.offhand
item replace entity @s armor.head from entity @a[scores={decoy_placed_by_player=1..},limit=1] armor.head
item replace entity @s armor.chest from entity @a[scores={decoy_placed_by_player=1..},limit=1] armor.chest
item replace entity @s armor.legs from entity @a[scores={decoy_placed_by_player=1..},limit=1] armor.legs
item replace entity @s armor.feet from entity @a[scores={decoy_placed_by_player=1..},limit=1] armor.feet

# if summoner doesnt have flag put on team anyways to hide its name plate
team add B_Decoy
team join B_Decoy
team modify B_Decoy nametagVisibility never

# if summoner has flag make decoy resember visual effects
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasBlueFlag] run team add B_Decoy
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasBlueFlag] run team modify B_Decoy nametagVisibility never
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasBlueFlag] run team modify B_Decoy color red
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasBlueFlag] run team join B_Decoy
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasRedFlag] run team add R_Decoy
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasRedFlag] run team modify R_Decoy nametagVisibility never
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasRedFlag] run team modify R_Decoy color blue
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasRedFlag] run team join R_Decoy

execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasBlueFlag] run tag @s add Decoy_has_fake_Bflag
execute if entity @p[scores={decoy_placed_by_player=1..},tag=HasRedFlag] run tag @s add Decoy_has_fake_Rflag
effect give @s[tag=Decoy_has_fake_Bflag] glowing infinite 1 true
effect give @s[tag=Decoy_has_fake_Rflag] glowing infinite 1 true

# reset players just placed decoy score
scoreboard players reset @p[scores={decoy_placed_by_player=1..}] decoy_placed_by_player

tag @s remove new_spawn
