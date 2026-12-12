#particle minecraft:firework ~ ~ ~ .2 .2 .2 0.6 10
summon firework_rocket ~ ~1 ~ {Silent:1b,Lifetime:-1,FireworksItem:{id:firework_rocket,components:{fireworks:{explosions:[{shape:star,colors:[I;16711680]},{shape:star,colors:[I;10682410]},{shape:large_ball,colors:[I;16711680]},{shape:large_ball,colors:[I;10682410]},{shape:star,colors:[I;16711680]},{shape:star,colors:[I;10682410]}]}}}}
summon tnt ^ ^ ^1 {fuse:0}
execute at @s run playsound item.trident.thunder player @a[distance=..200] ~ ~ ~ 2 0.4 1
tag @s add cryptid.athameproj.nuked
function cryptid:rituals/athame/projbreak