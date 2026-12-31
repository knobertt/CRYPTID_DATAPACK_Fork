execute if entity @s[tag=!phase.b] run function cryptid:boss/action/boss/attacks/spawnshockwave1
execute if entity @s[tag=phase.b] run function cryptid:boss/action/boss/attacks/spawnshockwave2



execute as @e[type=zombie, tag=boss.ring] at @s run tp @s ~ ~ ~ facing entity @e[sort=random, limit=1]


execute as @p[distance=0..12] at @s run function cryptid:action/player/corruptitem