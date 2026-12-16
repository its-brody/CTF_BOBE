# turn on locator bar
gamerule locatorBar true

# take players off the Locator Bar
execute as @a run attribute @s minecraft:waypoint_transmit_range base set 0


# first start locator bar (red and blue)
attribute @e[type=armor_stand,tag=Rbase_flag,limit=1] minecraft:waypoint_transmit_range base set 10000
waypoint modify @e[type=armor_stand,tag=Rbase_flag,limit=1] color red

waypoint modify @e[type=armor_stand,tag=Bbase_flag,limit=1] color blue
attribute @e[type=armor_stand,tag=Bbase_flag,limit=1] minecraft:waypoint_transmit_range base set 10000
# Note: I am not setting the custom style because if I do then people with out the resource pack will get no texture icons




# put this wear it needs to be
waypoint modify @e[type=armor_stand,tag=DroppedRedFlag,limit=1] color red
#style here
###
attribute @e[type=armor_stand,tag=DroppedRedFlag,limit=1] minecraft:waypoint_transmit_range base set 10000

waypoint modify @e[type=armor_stand,tag=DroppedBlueFlag,limit=1] color blue
#style here
###
attribute @e[type=armor_stand,tag=DroppedBlueFlag,limit=1] minecraft:waypoint_transmit_range base set 10000
