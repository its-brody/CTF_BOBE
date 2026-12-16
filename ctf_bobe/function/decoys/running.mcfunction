
# kill decoy after its time is up
scoreboard players add @e[type=mannequin,tag=decoy] decoy_life 1
execute as @e[type=mannequin,tag=decoy] if score @s decoy_life matches 600.. run kill @s

# if decoy get stuck add to their stuck score
execute as @e[type=minecraft:mannequin,tag=decoy,predicate=!ctf_bobe:decoy_movement_check] run scoreboard players add @s decoy_stuck 1
execute as @e[type=minecraft:mannequin,tag=decoy,predicate=!ctf_bobe:decoy_movement_check] at @s unless block ~ ~ ~ water run scoreboard players add @s decoy_verystuck 1


# just a temp rotation for now
execute as @e[type=mannequin,tag=decoy,sort=random,limit=1] if score $10secTimer BCTF_setup matches 0..50 at @s run rotate @s ~-1.75 ~ 
execute as @e[type=mannequin,tag=decoy,sort=random,limit=1] if score $10secTimer BCTF_setup matches 51..100 at @s run rotate @s ~1.75 ~ 
execute as @e[type=mannequin,tag=decoy,sort=random,limit=1] if score $10secTimer BCTF_setup matches 101..150 at @s run rotate @s ~-.75 ~ 
execute as @e[type=mannequin,tag=decoy,sort=random,limit=1] if score $10secTimer BCTF_setup matches 151..200 at @s run rotate @s ~.75 ~ 


# run unless jumping AND unless they should be falling
execute unless score $10secTimer BCTF_setup matches 50..52 unless score $10secTimer BCTF_setup matches 100..102 unless score $10secTimer BCTF_setup matches 150..152 unless score $10secTimer BCTF_setup matches 198..200 as @e[type=mannequin,tag=decoy] at @s if block ~ ~-.5 ~ #minecraft:all_decoy run function ctf_bobe:decoys/run
# run if decoy stuck, and unless middle of jump
execute unless score $10secTimer BCTF_setup matches 50..52 unless score $10secTimer BCTF_setup matches 100..102 unless score $10secTimer BCTF_setup matches 150..152 unless score $10secTimer BCTF_setup matches 198..200 as @e[type=mannequin,tag=decoy] at @s if score @s decoy_stuck matches 2.. run function ctf_bobe:decoys/run_assist
execute as @e[type=mannequin,tag=decoy] at @s if score @s decoy_stuck matches 2.. run scoreboard players remove @s decoy_stuck 1

# rotate if very stuck
execute as @e[type=mannequin,tag=decoy] at @s if score @s decoy_verystuck matches 10.. if score $10secTimer BCTF_setup matches 0..100 run rotate @s ~150 ~
execute as @e[type=mannequin,tag=decoy] at @s if score @s decoy_verystuck matches 10.. if score $10secTimer BCTF_setup matches 101..200 run rotate @s ~-150 ~
execute as @e[type=mannequin,tag=decoy] if score @s decoy_verystuck matches 10.. run scoreboard players reset @s decoy_verystuck

# jump

#jump cool down
scoreboard players remove @e[type=mannequin,tag=decoy,scores={decoy_jump_cooldown=1..}] decoy_jump_cooldown 1

execute as @e[type=minecraft:mannequin,tag=decoy,sort=random,limit=1] at @s unless block ~ ~ ~ water unless score @s decoy_jump_cooldown matches 1.. if score $10secTimer BCTF_setup matches 50 run function ctf_bobe:decoys/run_jump
execute as @e[type=minecraft:mannequin,tag=decoy,sort=random,limit=1] at @s unless block ~ ~ ~ water unless score @s decoy_jump_cooldown matches 1.. if score $10secTimer BCTF_setup matches 100 run function ctf_bobe:decoys/run_jump
execute as @e[type=minecraft:mannequin,tag=decoy,sort=random,limit=1] at @s unless block ~ ~ ~ water unless score @s decoy_jump_cooldown matches 1.. if score $10secTimer BCTF_setup matches 150 run function ctf_bobe:decoys/run_jump
execute as @e[type=minecraft:mannequin,tag=decoy,sort=random,limit=1] at @s unless block ~ ~ ~ water unless score @s decoy_jump_cooldown matches 1.. if score $10secTimer BCTF_setup matches 198 run function ctf_bobe:decoys/run_jump
# if decoy on edge of block it should jump off of it
execute as @e[type=minecraft:mannequin,tag=decoy] at @s unless score @s decoy_jump_cooldown matches 1.. if block ~ ~-1 ~ #minecraft:all_decoy if block ^ ^-1 ^.5 #minecraft:air_and_liquids run function ctf_bobe:decoys/run_jump_edge


# if there is a block infront of their eyes they can't get around then rotate quickly
execute as @e[type=minecraft:mannequin,tag=decoy] at @s anchored eyes if score $10secTimer BCTF_setup matches 0..100 if block ^ ^ ^1 #minecraft:all_decoy run rotate @s ~30 ~
execute as @e[type=minecraft:mannequin,tag=decoy] at @s anchored eyes if score $10secTimer BCTF_setup matches 101..200 if block ^ ^ ^1 #minecraft:all_decoy run rotate @s ~-30 ~
execute as @e[type=minecraft:mannequin,tag=decoy] at @s anchored eyes if score $10secTimer BCTF_setup matches 0..100 if block ^ ^-1 ^.5 #minecraft:fences_walls run rotate @s ~30 ~
execute as @e[type=minecraft:mannequin,tag=decoy] at @s anchored eyes if score $10secTimer BCTF_setup matches 101..200 if block ^ ^-1 ^.5 #minecraft:fences_walls run rotate @s ~-30 ~

# if decoy in water make it swim
execute as @e[type=mannequin,tag=decoy] at @s if block ~ ~1 ~ water run data merge entity @s {pose:"swimming"}
execute as @e[type=mannequin,tag=decoy] at @s unless block ~ ~ ~ water run data merge entity @s {pose:"standing"}
# swim up sometimes
execute as @e[type=mannequin,tag=decoy,sort=random,limit=1] at @s if score $10secTimer BCTF_setup matches 50..60 if block ~ ~1 ~ water run data merge entity @s {Motion:[0.0,0.1,0.0]}
execute as @e[type=mannequin,tag=decoy,sort=random,limit=1] at @s if score $10secTimer BCTF_setup matches 150..160 if block ~ ~1 ~ water run data merge entity @s {Motion:[0.0,0.1,0.0]}

# running particles
execute as @e[type=minecraft:mannequin,tag=decoy] at @s if block ~ ~-.25 ~ minecraft:sandstone run particle block{block_state:"minecraft:sandstone"} ~ ~-0.1 ~ 0 0 0 0.1 5
execute as @e[type=minecraft:mannequin,tag=decoy] at @s if block ~ ~-.25 ~ minecraft:grass_block run particle block{block_state:"minecraft:grass_block"} ~ ~-0.1 ~ 0 0 0 0.1 5
execute as @e[type=minecraft:mannequin,tag=decoy] at @s if block ~ ~-.25 ~ minecraft:sand run particle block{block_state:"minecraft:sand"} ~ ~-0.1 ~ 0 0 0 0.1 5
execute as @e[type=minecraft:mannequin,tag=decoy] at @s if block ~ ~-.25 ~ minecraft:stone run particle block{block_state:"minecraft:stone"} ~ ~-0.1 ~ 0 0 0 0.1 5
execute as @e[type=minecraft:mannequin,tag=decoy] at @s if block ~ ~-.25 ~ minecraft:gravel run particle block{block_state:"minecraft:gravel"} ~ ~-0.1 ~ 0 0 0 0.1 5
execute as @e[type=minecraft:mannequin,tag=decoy] at @s if block ~ ~-.25 ~ minecraft:cobblestone run particle block{block_state:"minecraft:cobblestone"} ~ ~-0.1 ~ 0 0 0 0.1 5


# has flag particles
execute as @e[type=mannequin,tag=Decoy_has_fake_Bflag] at @s run particle minecraft:dust{color:[0.0,0.0,1.0],scale:2.0f} ~ ~3 ~ 0 0 0 0 1 force
execute as @e[type=mannequin,tag=Decoy_has_fake_Rflag] at @s run particle minecraft:dust{color:[0.6,0.0,0.0],scale:2.0f} ~ ~3 ~ 0 0 0 0 1 force
# has flag fireworks
execute if score $fireworkflag BCTF_setup matches 299 as @e[type=mannequin,tag=Decoy_has_fake_Rflag] at @s if block ~ ~3 ~ minecraft:air if blocks ~ ~2 ~ ~ ~8 ~ ~ ~1 ~ masked run summon minecraft:firework_rocket ~ ~5 ~ {LifeTime:25,Tags:["red_firework"],FireworksItem:{id:"minecraft:firework_rocket",components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_trail:1b,colors:[I;16711680],fade_colors:[I;16711680]}]}},count:1}}
execute if score $fireworkflag BCTF_setup matches 299 as @e[type=mannequin,tag=Decoy_has_fake_Bflag] at @s if block ~ ~3 ~ minecraft:air if blocks ~ ~2 ~ ~ ~8 ~ ~ ~1 ~ masked run summon minecraft:firework_rocket ~ ~5 ~ {LifeTime:25,Tags:["blue_firework"],FireworksItem:{id:"minecraft:firework_rocket",components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_trail:1b,colors:[I;3698175],fade_colors:[I;4885759]}]}},count:1}}
