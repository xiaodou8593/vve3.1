#vve:vehicle/engine/gain_velocity_nflatten
# vve:vehicle/engine/main_nflatten调用

scoreboard players operation dec int = kvec_x int
scoreboard players operation idec int = temp_p int
function math:dec/_mult
execute store result score stemp_x int run scoreboard players operation dec int /= mass int

scoreboard players operation dec int = kvec_y int
scoreboard players operation idec int = temp_p int
function math:dec/_mult
execute store result score stemp_y int run scoreboard players operation dec int /= mass int

scoreboard players operation dec int = kvec_z int
scoreboard players operation idec int = temp_p int
function math:dec/_mult
execute store result score stemp_z int run scoreboard players operation dec int /= mass int

execute store result score inp int run compute default float vve:vehicle/engine/_stemp_dot_nvec 10000
execute store result score stemp_dx int run compute default float math:nvec/_scale_x 10000
execute store result score stemp_dy int run compute default float math:nvec/_scale_y 10000
execute store result score stemp_dz int run compute default float math:nvec/_scale_z 10000
scoreboard players operation stemp_x int -= stemp_dx int
scoreboard players operation stemp_y int -= stemp_dy int
scoreboard players operation stemp_z int -= stemp_dz int

execute if score temp_p int matches ..-1 run function vve:vehicle/engine/backward_friction