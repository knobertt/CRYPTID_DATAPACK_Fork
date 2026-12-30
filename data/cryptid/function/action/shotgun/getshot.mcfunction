tag @s remove cryptid.hitbygun

damage @s[tag=!cryptid,tag=!bosscryptid] 15 minecraft:player_attack by @p[tag=shootingun] from @p
damage @s[tag=cryptid] 20 minecraft:player_attack by @p[tag=shootingun] from @p
damage @s[tag=boss.skull] 30 minecraft:player_attack by @p[tag=shootingun] from @p




particle item{item:{id:nether_wart_block}} ~ ~1 ~ 0.4 0.4 0.4 0.1 120
execute rotated as @s[tag=!cryptid,tag=!bosscryptid] facing entity @p[tag=shootingun] eyes run tp @s ^ ^0.1 ^-0.2
playsound minecraft:entity.player.hurt ambient @a ~ ~ ~ 1 0.7

#too much kb lol
#execute rotated as @s[tag=!cryptid,tag=!bosscryptid] at @s anchored eyes facing entity @p[tag=shootingun] feet rotated ~ 0 positioned ^ ^0.1 ^0.3 run function cryptid:boss/action/enchantexplosion/spawngeneralkb

execute if entity @s[tag=cryptid.athameproj,type=item_display] at @s run function cryptid:rituals/athame/projnuke


##boss interactions

