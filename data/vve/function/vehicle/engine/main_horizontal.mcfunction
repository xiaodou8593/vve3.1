#vve:vehicle/engine/main_horizontal
# 发动机水平推进主程序
# 需要传入世界实体为执行者

function math:damp/_iter

# 判定迭代终止
function math:damp/_energy
scoreboard players operation temp_e int = res int
function math:damp/_threshold
scoreboard players operation res int *= 10 int
execute if score temp_e int <= res int run function math:damp/_converge

# 获取发动机功率
scoreboard players operation temp_p int = target_power int
scoreboard players operation temp_p int += damp_x int

# 获取水平投影方向
execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get kvec_x int
data modify storage math:io xyz[1] set value 0.0d
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get kvec_z int
data modify entity @s Pos set from storage math:io xyz
execute positioned 0.0 0.0 0.0 facing entity @s feet run tp @s ^ ^ ^1.0
data modify storage math:io xyz set from entity @s Pos
execute store result score fvec_x int run data get storage math:io xyz[0] 10000
execute store result score fvec_y int run data get storage math:io xyz[1] 10000
execute store result score fvec_z int run data get storage math:io xyz[2] 10000

# 获取前进速度
scoreboard players operation stemp_v int = vx int
scoreboard players operation stemp_v int *= fvec_x int
scoreboard players operation stemp_0 int = vy int
scoreboard players operation stemp_0 int *= fvec_y int
scoreboard players operation stemp_v int += stemp_0 int
scoreboard players operation stemp_0 int = vz int
scoreboard players operation stemp_0 int *= fvec_z int
scoreboard players operation stemp_v int += stemp_0 int
scoreboard players operation stemp_v int /= 10000 int

# 推进速度
execute if score shift_cnt_front int matches 1.. if score stemp_v int < v_max int run function vve:vehicle/engine/gain_velocity_h