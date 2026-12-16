# drop flag
execute if entity @s[tag=HasRedFlag,team=Blue] run tag @s remove HasRedFlag
execute if entity @s[tag=HasBlueFlag,team=Red] run tag @s remove HasBlueFlag

scoreboard players reset @s DropFlag

# this is to prevent adding time from purposely dropping the flag
tag @s add just_dropped_flag