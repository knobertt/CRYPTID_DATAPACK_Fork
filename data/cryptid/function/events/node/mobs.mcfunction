execute store result score @s cryptid.random run random value 1..18


execute if score @s cryptid.random matches 1..8 run execute as @e[distance=1..10,sort=random,limit=3] at @s run effect give @s minecraft:poison 6 2 true
execute if score @s cryptid.random matches 8..11 run execute as @e[distance=1..20,sort=nearest,limit=2,type=#cryptid:infestable] at @s run function cryptid:action/general/fireworksdeath
execute if score @s cryptid.random matches 12..15 run execute as @e[distance=1..12,limit=2,tag=!cryptid,type=#cryptid:infestable] at @s run function cryptid:action/hostile/advancecorrupt
execute if score @s cryptid.random matches 16..18 run execute as @e[distance=1..10,sort=random,limit=2,type=!player] at @s run attribute @s minecraft:generic.movement_speed modifier add 123021 1.1 add_multiplied_base

execute if score @s cryptid.random matches 1..15 run execute as @e[distance=1..10,sort=random,limit=2,tag=!cryptid.flower,tag=!cryptid.flower2] at @s positioned ^ ^ ^2.5 facing entity @e[sort=random,limit=1] eyes positioned over motion_blocking_no_leaves run function cryptid:action/spawnflower2
execute if score @s cryptid.random matches 16 run execute as @e[distance=1..10,sort=random,limit=1,tag=!cryptid.flower,tag=!cryptid.flower2] at @s positioned ^ ^ ^4.5 facing entity @e[sort=random,limit=1] eyes positioned over motion_blocking_no_leaves run function cryptid:action/spawnflower



