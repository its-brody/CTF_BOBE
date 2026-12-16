data modify entity @s Pos set from storage death Pos


# anything here with @s will be at the death location
execute as @a[tag=this,team=Blue] at @s run function ctf_bobe:red/redflagdropped
tp @e[type=minecraft:armor_stand,tag=DroppedRedFlag] @s

# kills the marker at players death position
kill @s