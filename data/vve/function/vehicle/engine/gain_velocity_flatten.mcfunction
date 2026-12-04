#vve:vehicle/engine/gain_velocity_flatten
# vve:vehicle/engine/main_flatten调用

scoreboard players operation dec int = kvec_x int
scoreboard players operation idec int = temp_p int
function math:dec/_mult
scoreboard players operation dec int /= mass int
scoreboard players operation vx int += dec int

scoreboard players operation dec int = kvec_z int
scoreboard players operation idec int = temp_p int
function math:dec/_mult
scoreboard players operation dec int /= mass int
scoreboard players operation vz int += dec int

execute if score temp_p int matches ..-1 run function vve:vehicle/engine/backward_friction