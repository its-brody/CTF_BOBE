kill @s
execute unless score $adventure_on BCTF_setup matches 1 run summon minecraft:tnt ~ ~ ~ {fuse:1}
execute if score $adventure_on BCTF_setup matches 1 run summon minecraft:creeper ~ ~ ~ {Invulnerable:1b,ExplosionRadius:4b,Fuse:1,ignited:1b,CustomName:"Grenade",attributes:[{id:"minecraft:knockback_resistance",base:1},{id:"minecraft:movement_speed",base:0}]}
