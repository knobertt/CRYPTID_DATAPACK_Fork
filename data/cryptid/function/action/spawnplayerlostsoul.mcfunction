execute if entity @n[tag=cryptid.digger,type=vindicator,distance=..0.1] run return fail


particle dust_pillar{block_state:{Name:netherrack}} ~ ~ ~ 0.5 0 0.5 0 50
summon vindicator ~ ~ ~ {CustomName:'[{"translate":"cryptid.entity.lost_soul","color":"red"}]', Tags:["cryptid", "cryptid.digger"], Silent:1b, ArmorItems:[{},{},{},{id:potion,components:{"minecraft:custom_model_data":1303},count:1}],ArmorDropChances:[0f,0f,0f,0f],attributes:[{id:"generic.knockback_resistance",base:0.7f},{id:"generic.follow_range",base:50f}]}
scoreboard players set @e[tag=cryptid.digger,type=vindicator,tag=!cryptid.markerapplied] cryptid.mob.class 2
effect give @e[tag=cryptid.digger,type=vindicator,tag=!cryptid.markerapplied] slowness 1 20 true
execute as @e[type=vindicator, tag=cryptid.digger, tag=!cryptid.markerapplied] at @s run function cryptid:action/general/spawntickmarker {"name":"tickdigger"}

