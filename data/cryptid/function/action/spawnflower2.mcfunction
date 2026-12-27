
summon minecraft:item_display ~ ~ ~ {CustomName:'[{"translate":"cryptid.entity.corpse_flower"}]', Silent:1b, Tags:["cryptid","cryptid.flower", "cryptid.flower2","cryptid.timer"],teleport_duration:0}


execute as @e[type=item_display, tag=cryptid.flower, tag=!cryptid.markerapplied] at @s run function cryptid:action/general/spawntickmarker {"name":"tickflower"}



execute if score @s cryptid.infestedtimer matches 100.. run particle falling_dust{block_state:{Name:red_concrete}} ~ ~1 ~ 0.2 0.2 0.2 10 500