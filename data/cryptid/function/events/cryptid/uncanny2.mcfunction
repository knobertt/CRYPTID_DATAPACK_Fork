effect give @s minecraft:slowness 1 2 true
execute as @e[distance=1..50, type=!player,limit=3,sort=nearest,tag=!cryptid,type=!#cryptid:nonliving] at @s run function cryptid:action/spawnflower

execute positioned ~1 ~-1 ~1 run function cryptid:action/spawnflower2
execute positioned ~-1 ~-1 ~1 run function cryptid:action/spawnflower2
execute positioned ~1 ~-1 ~-1 run function cryptid:action/spawnflower2
execute positioned ~-1 ~-1 ~-1 run function cryptid:action/spawnflower2

execute at @s run spreadplayers ~ ~ 5 25 false @e[tag=cryptid.flower2,distance=..8,type=item_display] 
playsound minecraft:cryptid.ambience.foreboding ambient @a ~ ~ ~1000 100 0.8