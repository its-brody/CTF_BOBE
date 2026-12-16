
# added custom model data to this command so it looks like a grenade below (thisi s just backup) # /summon snowball ~ ~ ~ {Tags:["spball","init"],Passengers:[{id:"minecraft:area_effect_cloud",Age:-2147483648,Duration:-1,WaitTime:-2147483648,Tags:["spitem"]}]}

summon minecraft:snowball ~ ~ ~ {Tags:["spball","init"],Passengers:[{id:"minecraft:area_effect_cloud",Duration:-1,Age:-2147483648,WaitTime:-2147483648,Tags:["spitem"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}],Item:{id:"minecraft:snowball",components:{"minecraft:custom_model_data":{floats:[1.0f]}},count:1}}
data modify entity @e[type=minecraft:snowball,tag=spball,tag=init,limit=1] Owner set from entity @s Owner
data modify entity @e[type=minecraft:snowball,tag=spball,tag=init,limit=1] Motion set from entity @s Motion
tag @e[type=minecraft:snowball,tag=spball,tag=init,limit=1] remove init

kill @s
