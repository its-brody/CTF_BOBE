
# set red mine
execute as @e[type=minecraft:silverfish,tag=redmine] at @s run summon minecraft:armor_stand ~ ~-.8 ~ {NoGravity:1b,Small:1b,Invisible:1b,NoBasePlate:1b,Health:1.0f,Tags:["redmine","mine"],Pose:{Body:[90.0f,90.0f,90.0f],LeftLeg:[180.0f,0.0f,0.0f],RightLeg:[180.0f,0.0f,0.0f],Head:[0.0f,0.0f,90.0f]},DisabledSlots:30,equipment:{head:{id:"minecraft:polished_blackstone_button",count:1}}}
execute as @e[type=minecraft:silverfish,tag=redmine] at @s run playsound minecraft:block.crop.break master @a[distance=..10] ~ ~ ~ 1 1.5
execute as @e[type=minecraft:silverfish,tag=redmine] at @s run kill @e[type=minecraft:silverfish,distance=..3,tag=redmine]

# set blue mine
execute as @e[type=minecraft:silverfish,tag=bluemine] at @s run summon minecraft:armor_stand ~ ~-.8 ~ {NoGravity:1b,Small:1b,Invisible:1b,NoBasePlate:1b,Health:1.0f,Tags:["bluemine","mine"],Pose:{Body:[90.0f,90.0f,90.0f],LeftLeg:[180.0f,0.0f,0.0f],RightLeg:[180.0f,0.0f,0.0f],Head:[0.0f,0.0f,90.0f]},DisabledSlots:30,equipment:{head:{id:"minecraft:polished_blackstone_button",count:1}}}
execute as @e[type=minecraft:silverfish,tag=bluemine] at @s run playsound minecraft:block.crop.break master @a[distance=..10] ~ ~ ~ 1 1.5
execute as @e[type=minecraft:silverfish,tag=bluemine] at @s run kill @e[type=minecraft:silverfish,distance=..3,tag=bluemine]


# force load where they are so they can be deleted later
execute as @e[type=minecraft:armor_stand,tag=mine] at @s run forceload add ~ ~
