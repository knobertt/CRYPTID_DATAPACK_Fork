advancement revoke @s only cryptid:checktrim
#execute if data entity @s active_effects[{id:"minecraft:absorption"}] run return fail
execute if score @s cryptid.runecount matches -2147483648..2147483647 run return fail
##use scorborad on temp for math use score on plyer for time
scoreboard players reset #TEMP cryptid.runecount
execute if items entity @s armor.head *[minecraft:trim~{pattern:"cryptid:runicprotection"}] run scoreboard players add #TEMP cryptid.runecount 1
execute if items entity @s armor.chest *[minecraft:trim~{pattern:"cryptid:runicprotection"}] run scoreboard players add #TEMP cryptid.runecount 1
execute if items entity @s armor.legs *[minecraft:trim~{pattern:"cryptid:runicprotection"}] run scoreboard players add #TEMP cryptid.runecount 1
execute if items entity @s armor.feet *[minecraft:trim~{pattern:"cryptid:runicprotection"}] run scoreboard players add #TEMP cryptid.runecount 1

effect give @s absorption 120 1
playsound block.enchantment_table.use ambient @a ~ ~ ~ 0.3 1.4
scoreboard players set @s cryptid.runecount 240

execute at @s run particle enchant ~ ~0.5 ~ 0.2 0.3 0.2 1 25

execute if score #TEMP cryptid.runecount matches 1 run damage @s 6 cryptid:bleedout
execute if score #TEMP cryptid.runecount matches 2 run damage @s 4 cryptid:bleedout
execute if score #TEMP cryptid.runecount matches 3 run damage @s 3 cryptid:bleedout
execute if score #TEMP cryptid.runecount matches 4 run damage @s 2 cryptid:bleedout