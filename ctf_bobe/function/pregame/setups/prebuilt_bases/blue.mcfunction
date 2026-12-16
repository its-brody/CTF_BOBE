
# place down base 1
execute if score $prebuilt_base_blue_ID BCTF_setup matches 1 run place template minecraft:blue_base_1 ~-22 ~-34 ~-22
execute if score $prebuilt_base_blue_ID BCTF_setup matches 1 run summon minecraft:area_effect_cloud ~ ~2.25 ~ {Duration:2147483647,Tags:["bluebase","base","adjusted"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
execute if score $prebuilt_base_blue_ID BCTF_setup matches 1 run kill @e[type=minecraft:area_effect_cloud,tag=bluebase,tag=!adjusted]
execute if score $prebuilt_base_blue_ID BCTF_setup matches 1 run tp @a[tag=CTF_host] ~ ~2 ~
execute if score $prebuilt_base_blue_ID BCTF_setup matches 1 run tp @a[distance=..10,team=Blue] ~ ~2 ~

# place down base 2
execute if score $prebuilt_base_blue_ID BCTF_setup matches 2 run place template minecraft:blue_base_2 ~-14 ~-28 ~-14
execute if score $prebuilt_base_blue_ID BCTF_setup matches 2 run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:2147483647,Tags:["bluebase","base","adjusted"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
execute if score $prebuilt_base_blue_ID BCTF_setup matches 2 run kill @e[type=minecraft:area_effect_cloud,tag=bluebase,tag=!adjusted]


# place down base 3
execute if score $prebuilt_base_blue_ID BCTF_setup matches 3 run place template minecraft:blue_base_3 ~-23 ~-21 ~-23
execute if score $prebuilt_base_blue_ID BCTF_setup matches 3 run summon minecraft:area_effect_cloud ~ ~6.25 ~ {Duration:2147483647,Tags:["bluebase","base","adjusted"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
execute if score $prebuilt_base_blue_ID BCTF_setup matches 3 run kill @e[type=minecraft:area_effect_cloud,tag=bluebase,tag=!adjusted]
execute if score $prebuilt_base_blue_ID BCTF_setup matches 3 run tp @a[tag=CTF_host] ~ ~6 ~
execute if score $prebuilt_base_blue_ID BCTF_setup matches 3 run tp @a[distance=..15,team=Blue] ~ ~6 ~

# place down base 4
execute if score $prebuilt_base_blue_ID BCTF_setup matches 4 run place template minecraft:blue_base_4 ~-22 ~-26 ~-23
execute if score $prebuilt_base_blue_ID BCTF_setup matches 4 run summon minecraft:area_effect_cloud ~ ~ ~ {Duration:2147483647,Tags:["bluebase","base","adjusted"],Radius:0.0f,custom_particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}}}
execute if score $prebuilt_base_blue_ID BCTF_setup matches 4 run kill @e[type=minecraft:area_effect_cloud,tag=bluebase,tag=!adjusted]
