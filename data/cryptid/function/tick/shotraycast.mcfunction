execute if score @s cryptid.range matches 80..110 positioned ~-.99 ~-.99 ~-.99 as @e[tag=!shootingun, type=!#cryptid:shotgunimmune] positioned ~.99 ~.99 ~.99 as @s[dx=0] run tag @s add cryptid.hitbygun
execute if score @s cryptid.range matches 30..80 as @e[distance=0.01..2, limit=3, sort=random,tag=!shootingun, type=!#cryptid:shotgunimmune] run tag @s add cryptid.hitbygun
execute if score @s cryptid.range matches ..29 as @e[distance=0.01..3, limit=3, sort=random, type=!#cryptid:shotgunimmune] run tag @s add cryptid.hitbygun
execute if score @s cryptid.range matches ..29 if entity @e[distance=0.01..3, limit=3, sort=random,type=!#cryptid:shotgunimmune] run scoreboard players set @s cryptid.range 0








execute if block ~ ~ ~ glass run particle item{item:{id:glass}} ~ ~1 ~ 0.4 0.4 0.4 0.1 420
execute if block ~ ~ ~ glass run playsound minecraft:block.glass.break ambient @a[distance=0..10]
execute if block ~ ~ ~ glass run setblock ~ ~ ~ air


execute if block ~ ~ ~ #minecraft:wooden_doors run particle item{item:{id:oak_door}} ~ ~1 ~ 0.4 0.4 0.4 0.1 420
execute if block ~ ~ ~ #minecraft:wooden_doors run playsound minecraft:entity.zombie.break_wooden_door ambient @a[distance=0..10] ~ ~ ~ 1 0.8
execute if block ~ ~ ~ #minecraft:wooden_doors run setblock ~ ~ ~ air






particle ash ~ ~ ~ 0.1 0.1 0.1 0.01 10

scoreboard players remove @s cryptid.range 1

execute if score @s cryptid.range matches 1.. if block ~ ~ ~ #cryptid:nonsolid positioned ^ ^ ^0.6 run return run function cryptid:tick/shotraycast

execute as @e[tag=cryptid.hitbygun,type=!#cryptid:shotgunimmune] at @s run function cryptid:action/shotgun/getshot
tag @s remove shootingun
