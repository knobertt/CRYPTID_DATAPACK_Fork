##check if loaded
execute if score @s cryptid.shotgunammo2 matches ..0 run return fail
scoreboard players remove @s cryptid.shotgunammo2 1
scoreboard players set @s cryptid.shotgun.cooldown 80



stopsound @p ambient minecraft:cryptid.shotfire
execute as @p[tag=!boss.fight.1] anchored eyes run damage @s 4 cryptid:bleedout by @s



tag @s add shootingun
execute at @s anchored eyes run scoreboard players set @s cryptid.maxrange 90
execute anchored eyes run scoreboard players set @s cryptid.hitcount 0
execute at @s anchored eyes positioned ^ ^ ^0.2 run function cryptid:tick/shotraycast



##particles
execute as @p at @s anchored eyes run particle minecraft:campfire_signal_smoke ^0.01 ^ ^1 ^ ^ ^1000000 0.000005 0
execute as @p at @s anchored eyes run particle minecraft:campfire_signal_smoke ^ ^ ^0.095 ^ ^ ^1000000 0.000005 0
execute as @p at @s anchored eyes run particle minecraft:campfire_signal_smoke ^ ^-0.01 ^0.015 ^ ^ ^1000000 0.000005 0
execute as @p at @s anchored eyes run particle minecraft:campfire_signal_smoke ^0.02 ^ ^1.5 ^ ^ ^1000000 0.000005 0
execute as @p at @s anchored eyes run particle minecraft:campfire_signal_smoke ^ ^ ^0.195 ^ ^ ^1000000 0.000005 0
execute as @p at @s anchored eyes run particle minecraft:campfire_signal_smoke ^ ^-0.02 ^0.025 ^ ^ ^1000000 0.000005 0


execute as @p at @s anchored eyes run particle minecraft:smoke ^ ^ ^0.3 0.2 0.2 0.2 0.01 50
execute as @p at @s anchored eyes run particle minecraft:smoke ^ ^ ^0.3 0.2 0.2 0.2 0.01 40

execute as @p at @s anchored eyes run particle minecraft:flash ^ ^ ^3.3 0.2 0.2 0.2 0.001 50


##particle plume
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^ ^1 ^4 ^ ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^ ^0.9 ^1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^ ^0.8 ^4 ^ ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^0.1 ^0.7 ^1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^0.1 ^0.6 ^4 ^ ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^0.1 ^0.1 ^0.5 ^1 ^4 ^1000000 0.0000002 0

execute as @p at @s anchored eyes run particle minecraft:large_smoke ^ ^0.1 ^ ^-1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^ ^0.1 ^.1 ^-1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^ ^0.1 ^.2 ^1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^ ^-0.1 ^.3 ^-1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^ ^-0.1 ^.4 ^1 ^4 ^1000000 0.0000002 0
execute as @p at @s anchored eyes run particle minecraft:large_smoke ^ ^-0.1 ^.5 ^-1 ^4 ^1000000 0.0000002 0




#Recoil
execute as @p at @s run tp @s ^ ^ ^ ~ ~-20
playsound minecraft:cryptid.shotfire ambient @a[distance=0..20] ~ ~ ~ 1 1.2



