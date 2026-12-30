#normal tree
tag @s remove hurt

execute if score @s cryptid.damagedealt matches 1.. run return fail
scoreboard players set @s cryptid.damagedealt 20

tp @s ~ ~ ~ facing entity @p eyes
playsound entity.zombie.break_wooden_door master @a ~ ~ ~ 1 0.6
scoreboard players remove @s cryptid.tree.health 1
particle block{block_state:{Name:red_concrete}} ~ ~4 ~ 0.5 3 0.5 2 250


execute if score @s cryptid.tree.health matches ..0 run function cryptid:events/quietkill