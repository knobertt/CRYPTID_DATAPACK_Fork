#init
execute if entity @s[tag=!init] run tp @s ~ ~-2 ~
execute if entity @s[tag=!init] run data merge entity @s {item:{id:potion,components:{"minecraft:custom_model_data":1312},count:1},teleport_duration:2,item_display:head,transformation:{translation:[0.0,1.2,0.0]}}
execute if entity @s[tag=!init] run tag @s add init

execute store result score @s cryptid.player.random run random value 1..18000

##Flower radom effects

execute if score @s cryptid.player.random matches 1..4 run execute as @e[distance=1..20, sort=random, limit=1] at @s run function cryptid:events/general/spawnmouth
execute if score @s cryptid.player.random matches 5..9 run function cryptid:events/node/block
execute if score @s cryptid.player.random matches 10..15 run function cryptid:events/node/jump
execute if score @s cryptid.player.random matches 16..19 run function cryptid:events/cryptid/chunkgrass
execute if score @s cryptid.player.random matches 21..23 run function cryptid:events/action/spawntree
execute if score @s cryptid.player.random matches 24..27 as @e[distance=..10,limit=2] at @s run function cryptid:action/meatmitestart
execute if score @s cryptid.player.random matches 27..30 as @e[distance=..10,limit=2] at @s run function cryptid:action/hostile/advancecorrupt

##Non spreading version
execute as @s[tag=!cryptid.flower2] if score .heartbeat cryptid.globalevent matches 4 run scoreboard players remove @p[distance=0..12] cryptid.player.flux.modifier 2 
execute if score @s[tag=!cryptid.flower2] cryptid.player.random matches 30..60 run function cryptid:events/node/mobs
execute if score @s[tag=cryptid.flower2] cryptid.player.random matches 1..30 run function cryptid:action/general/explodedeath

##kill
execute if score @s cryptid.player.random matches 100..190 if score @s cryptid.timer matches ..-300 run function cryptid:action/general/grounddeath

#tick
particle falling_dust{block_state:{Name:red_concrete}} ~ ~2 ~ 0.4 0.4 0.4 10 1
execute if score .heartbeat cryptid.globalevent matches 1 run effect give @p[distance=..2] nausea 7 0
execute unless block ~ ~ ~ #cryptid:nonsolid run tp @s ~ ~0.1 ~
