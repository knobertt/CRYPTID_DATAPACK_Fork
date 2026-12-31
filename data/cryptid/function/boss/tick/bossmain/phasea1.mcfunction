
##spawn skulls if distance campers!!!
execute if entity @a[distance=38..60] if score @s cryptid.boss.10 matches 20 run execute positioned ~ ~20 ~ facing entity @e[sort=random, limit=1] eyes positioned ^ ^ ^5 run function cryptid:boss/action/boss/attacks/skull/spawnseekerskull





##timeLINE


execute if score @s cryptid.bosstime matches 2 run function cryptid:boss/action/boss/actions/tweakrings


execute if score @s cryptid.bosstime matches 10 run function cryptid:boss/action/boss/attacks/swords1


execute if score @s cryptid.bosstime matches 50 run execute if score @s cryptid.bosstime matches 5 run function cryptid:boss/action/boss/actions/orbs


execute if score @s cryptid.bosstime matches 120 run execute if score @s cryptid.bosstime matches 540 run execute as @a[distance=0..50, limit=2] at @s run function cryptid:boss/action/boss/attacks/sword/swords2


execute if score @s cryptid.bosstime matches 180 run function cryptid:boss/action/boss/attacks/swords1


execute if score @s cryptid.bosstime matches 260 run function cryptid:boss/action/boss/attacks/circleswordstep




return fail

execute if score @s cryptid.bosstime matches 4 run function cryptid:boss/action/boss/actions/pillars
execute if score @s cryptid.bosstime matches 5 run function cryptid:boss/action/boss/actions/orbs
execute if score @s cryptid.bosstime matches 10 run function cryptid:boss/action/boss/actions/circlesword
execute if score @s cryptid.bosstime matches 150 run function cryptid:boss/action/boss/attacks/swords1
execute if score @s cryptid.bosstime matches 180 run function cryptid:boss/action/boss/actions/handline
execute if score @s cryptid.bosstime matches 220 run function cryptid:boss/action/boss/attacks/swords1
execute if score @s cryptid.bosstime matches 260 run function cryptid:boss/action/boss/actions/handline
execute if score @s cryptid.bosstime matches 300 run function cryptid:boss/action/boss/attacks/swords1
execute if score @s cryptid.bosstime matches 340 run function cryptid:boss/action/boss/actions/handline
execute if score @s cryptid.bosstime matches 380 run function cryptid:boss/action/boss/attacks/swords1
execute if score @s cryptid.bosstime matches 420 run function cryptid:boss/action/boss/actions/handline
execute if score @s cryptid.bosstime matches 460 run function cryptid:boss/action/boss/attacks/swords1
execute if score @s cryptid.bosstime matches 500 run function cryptid:boss/action/boss/actions/handline
execute if score @s cryptid.bosstime matches 540 run execute as @a[distance=0..50, limit=2] at @s run function cryptid:boss/action/boss/attacks/sword/swords2
execute if score @s cryptid.bosstime matches 600 run function cryptid:boss/action/boss/attacks/spawnsuperskull
execute if score @s cryptid.bosstime matches 650 run function cryptid:boss/action/boss/attacks/spawnsuperskull
execute if score @s cryptid.bosstime matches 700 run function cryptid:boss/action/boss/attacks/spawnsuperskull
execute if score @s cryptid.bosstime matches 790 run function cryptid:boss/action/boss/attacks/spawnsuperskull
execute if score @s cryptid.bosstime matches 850 run function cryptid:boss/action/boss/actions/orbs
execute if score @s cryptid.bosstime matches 910 run function cryptid:boss/action/boss/actions/circlesword
execute if score @s cryptid.bosstime matches 949 run function cryptid:boss/action/boss/actions/seekerskulls



#################explosions randomly

execute if score @s cryptid.bosstime matches 400 run function cryptid:boss/action/boss/actions/tweakrings
execute if score @s cryptid.bosstime matches 800 run function cryptid:boss/action/boss/actions/tweakrings
