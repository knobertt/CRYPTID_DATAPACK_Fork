###new 0.6 block step
scoreboard players add @s cryptid.range 1


execute if score @s cryptid.range matches 0..30 positioned ~-.99 ~-.99 ~-.99 as @e[tag=!shootingun,tag=!cryptid.hitbygun, type=!#cryptid:shotgunimmune] positioned ~.99 ~.99 ~.99 as @s[dx=0] run function cryptid:action/shotgun/hit
execute if score @s cryptid.range matches 30..60 as @e[distance=0.01..2, sort=random,tag=!shootingun,tag=!cryptid.hitbygun, type=!#cryptid:shotgunimmune] run function cryptid:action/shotgun/hit
execute if score @s cryptid.range matches 60..90 as @e[distance=0.01..3, sort=random,tag=!shootingun,tag=!cryptid.hitbygun, type=!#cryptid:shotgunimmune] run function cryptid:action/shotgun/hit
execute if score @s cryptid.range matches 90..110 as @e[distance=0.01..4, sort=random,tag=!shootingun,tag=!cryptid.hitbygun, type=!#cryptid:shotgunimmune] run function cryptid:action/shotgun/hit


 


execute if block ~ ~ ~ glass run particle item{item:{id:glass}} ~ ~1 ~ 0.4 0.4 0.4 0.1 420
execute if block ~ ~ ~ glass run playsound minecraft:block.glass.break ambient @a[distance=0..10]
execute if block ~ ~ ~ glass run setblock ~ ~ ~ air


execute if block ~ ~ ~ #minecraft:wooden_doors run particle item{item:{id:oak_door}} ~ ~1 ~ 0.4 0.4 0.4 0.1 420
execute if block ~ ~ ~ #minecraft:wooden_doors run playsound minecraft:entity.zombie.break_wooden_door ambient @a[distance=0..10] ~ ~ ~ 1 0.8
execute if block ~ ~ ~ #minecraft:wooden_doors run setblock ~ ~ ~ air






particle ash ~ ~ ~ 0.1 0.1 0.1 0.01 10

execute if score @s cryptid.range < @s cryptid.maxrange if score @s cryptid.hitcount matches ..9 if block ~ ~ ~ #cryptid:nonsolid positioned ^ ^ ^0.6 run return run function cryptid:tick/shotraycast
execute if score @s cryptid.range matches 0..30 run particle minecraft:campfire_cosy_smoke ^ ^ ^-0.5 0.1 0.1 0.1 0 5
execute if score @s cryptid.range matches 31..70 run particle minecraft:campfire_cosy_smoke ^ ^ ^-0.5 0.5 0.5 0.5 0 15
execute if score @s cryptid.range matches 71..110 run particle minecraft:campfire_cosy_smoke ^ ^ ^-0.5 1.5 1.5 1.5 0 30








execute as @e[tag=cryptid.hitbygun,type=!#cryptid:shotgunimmune] at @s run function cryptid:action/shotgun/getshot
tag @s remove shootingun
