#vve:vehicle/engine/gain_velocity_h
# vve:vehicle/engine/main_horizontal调用
# vve:vehicle/engine/main_nvec调用

scoreboard players operation dec int = fvec_x int
scoreboard players operation idec int = temp_p int
function math:dec/_mult
scoreboard players operation dec int /= mass int
scoreboard players operation vx int += dec int

scoreboard players operation dec int = fvec_y int
scoreboard players operation idec int = temp_p int
function math:dec/_mult
scoreboard players operation dec int /= mass int
scoreboard players operation vy int += dec int

scoreboard players operation dec int = fvec_z int
scoreboard players operation idec int = temp_p int
function math:dec/_mult
scoreboard players operation dec int /= mass int
scoreboard players operation vz int += dec int

execute if score temp_p int matches ..-1 run function vve:vehicle/engine/backward_friction