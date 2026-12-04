#vve:vehicle/engine_v/main_nvec
# 新发动机沿法平面推进主程序(前进速度贪婪)
# 需要传入世界实体为执行者

execute unless score shift_cnt_front int matches 1.. run return fail

# 获取投影前进方向
execute store result score inp int run compute default float vve:vehicle/engine/_kvec_dot_nvec 10000
execute store result score stemp_x int run compute default float math:nvec/_scale_x 10000
execute store result score stemp_y int run compute default float math:nvec/_scale_y 10000
execute store result score stemp_z int run compute default float math:nvec/_scale_z 10000
execute store result storage math:io xyz[0] double -0.0001 run scoreboard players operation stemp_x int -= kvec_x int
execute store result storage math:io xyz[1] double -0.0001 run scoreboard players operation stemp_y int -= kvec_y int
execute store result storage math:io xyz[2] double -0.0001 run scoreboard players operation stemp_z int -= kvec_z int
data modify entity @s Pos set from storage math:io xyz
execute positioned 0.0 0.0 0.0 facing entity @s feet run tp @s ^ ^ ^1.0
data modify storage math:io xyz set from entity @s Pos
execute store result score fvec_x int run data get storage math:io xyz[0] 10000
execute store result score fvec_y int run data get storage math:io xyz[1] 10000
execute store result score fvec_z int run data get storage math:io xyz[2] 10000

# 计算前向速度
execute store result score stemp_v int run compute default float vve:vehicle/_calc_fvec_v

# 计算速度误差
scoreboard players operation damp_x int = stemp_v int
scoreboard players operation damp_x int -= target_power int

# 阻尼迭代
function math:damp/_iter
# 判定迭代终止
function math:damp/_energy
scoreboard players operation temp_e int = res int
function math:damp/_threshold
scoreboard players operation res int *= 10 int
execute if score temp_e int <= res int run function math:damp/_converge

# 输出速度增量

# 计算增量大小
scoreboard players operation damp_x int += target_power int
scoreboard players operation damp_x int -= stemp_v int
scoreboard players operation stemp_abs int = damp_x int
execute if score stemp_abs int matches ..-1 run scoreboard players operation stemp_abs int *= -1 int
scoreboard players operation stemp_sign int = damp_x int
scoreboard players operation stemp_sign int /= stemp_abs int
scoreboard players operation stemp_abs int < v_max int
# 前进速度贪婪
execute if score target_power int matches 1.. run scoreboard players operation stemp_sign int > 0 int
execute store result score stemp_dx int \
	store result score stemp_dy int \
	store result score stemp_dz int \
	run scoreboard players operation stemp_abs int *= stemp_sign int

# 计算增量分量
scoreboard players operation stemp_dx int *= fvec_x int
scoreboard players operation stemp_dy int *= fvec_y int
scoreboard players operation stemp_dz int *= fvec_z int
scoreboard players operation stemp_dx int /= 10000 int
scoreboard players operation stemp_dy int /= 10000 int
scoreboard players operation stemp_dz int /= 10000 int

scoreboard players operation vx int += stemp_dx int
scoreboard players operation vy int += stemp_dy int
scoreboard players operation vz int += stemp_dz int