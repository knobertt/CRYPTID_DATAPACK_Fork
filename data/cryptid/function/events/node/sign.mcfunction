execute store result score @s cryptid.random run random value 1..17

execute if score @s cryptid.random matches 2 run setblock ~ ~-1 ~ netherrack
