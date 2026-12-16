# spread depending on world size
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 6000000 run spreadplayers ~ ~ 0 7500 false @s
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 100 run spreadplayers ~ ~ 0 50 false @s
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 250 run spreadplayers ~ ~ 0 120 false @s
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 500 run spreadplayers ~ ~ 0 240 false @s
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 1000 run spreadplayers ~ ~ 0 490 false @s
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 2500 run spreadplayers ~ ~ 0 1240 false @s
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 5000 run spreadplayers ~ ~ 0 2490 false @s
execute as @a[tag=CTF_host,limit=1] at @s if score $world_size BCTF_setup matches 10000 run spreadplayers ~ ~ 0 4990 false @s

# searching tellraw
tellraw @a[tag=CTF_host,limit=1] ["","\n",{text:"Seaching..",italic:1b,color:"gray",type:"text"}]
