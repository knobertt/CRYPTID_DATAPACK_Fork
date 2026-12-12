##check if loaded
execute if score @s cryptid.shotgunammo matches ..0 run return fail
scoreboard players remove @s cryptid.shotgunammo 1
scoreboard players set @s cryptid.shotgun.cooldown 80

stopsound @s ambient minecraft:cryptid.shotfire
execute as @s[tag=!boss.fight.1] anchored eyes run damage @s 6 cryptid:bleedout by @s



tag @s add shootingun
execute anchored eyes run scoreboard players set @s cryptid.maxrange 70
execute anchored eyes run scoreboard players set @s cryptid.hitcount 0
execute anchored eyes positioned ^ ^ ^0.2 run function cryptid:tick/shotraycast



##particles
execute anchored eyes run particle minecraft:campfire_cosy_smoke ^0.01 ^ ^1 ^ ^ ^1000000 0.000005 0
execute anchored eyes run particle minecraft:campfire_cosy_smoke ^ ^ ^0.095 ^ ^ ^1000000 0.000005 0
execute anchored eyes run particle minecraft:campfire_cosy_smoke ^ ^-0.01 ^0.015 ^ ^ ^1000000 0.000005 0

execute anchored eyes run particle minecraft:smoke ^ ^ ^0.3 0.2 0.2 0.2 0.01 50
execute anchored eyes run particle minecraft:flash ^ ^ ^3.3 0.2 0.2 0.2 0.01 30


##particle plume
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^ ^1 ^4 ^ ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^ ^0.9 ^1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^ ^0.8 ^4 ^ ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^0.1 ^0.7 ^1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^0.1 ^0.6 ^4 ^ ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^0.1 ^0.5 ^1 ^4 ^1000000 0.0000002 0




#Recoil
execute as @p at @s run tp @s ^ ^ ^ ~ ~-25
playsound minecraft:cryptid.shotfire ambient @a[distance=0..20] ~ ~ ~ 1 1.2

