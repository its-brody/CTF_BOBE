
execute as @a[scores={TP_2_Base=1..},team=Red] run tp @s @e[type=minecraft:area_effect_cloud,tag=redbase,limit=1]
execute as @a[scores={TP_2_Base=1..},team=Blue] run tp @s @e[type=minecraft:area_effect_cloud,tag=bluebase,limit=1]

scoreboard players set @a[scores={TP_2_Base=1..}] dropflag 0

# reset there tp score
scoreboard players reset @a[scores={TP_2_Base=1..}] TP_2_Base



