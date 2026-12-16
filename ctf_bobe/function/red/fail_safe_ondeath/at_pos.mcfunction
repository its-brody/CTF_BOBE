data modify entity @s Pos set from storage death Pos


# anything here with @s will be at the death location
execute as @a[tag=this,team=Red] at @s run function ctf_bobe:blue/blueflagdropped
tp @e[type=minecraft:armor_stand,tag=DroppedBlueFlag] @s

# kills the marker at players death position
kill @s