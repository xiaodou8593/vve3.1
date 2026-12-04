#vve:vehicle/engine_v/main_nflatten
# 新发动机沿法平面推进主程序(前进速度贪婪，动力损耗)

execute unless score shift_cnt_front int matches 1.. run return fail

# 计算前向速度
execute store result score stemp_v int run compute default float vve:vehicle/_calc_forward_v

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
execute store result score stemp_x int \
	store result score stemp_y int \
	store result score stemp_z int \
	run scoreboard players operation stemp_abs int *= stemp_sign int

# 计算增量分量
scoreboard players operation stemp_x int *= kvec_x int
scoreboard players operation stemp_y int *= kvec_y int
scoreboard players operation stemp_z int *= kvec_z int
scoreboard players operation stemp_x int /= 10000 int
scoreboard players operation stemp_y int /= 10000 int
scoreboard players operation stemp_z int /= 10000 int

execute store result score inp int run compute default float vve:vehicle/engine/_stemp_dot_nvec 10000
execute store result score stemp_dx int run compute default float math:nvec/_scale_x 10000
execute store result score stemp_dy int run compute default float math:nvec/_scale_y 10000
execute store result score stemp_dz int run compute default float math:nvec/_scale_z 10000
scoreboard players operation stemp_x int -= stemp_dx int
scoreboard players operation stemp_y int -= stemp_dy int
scoreboard players operation stemp_z int -= stemp_dz int

scoreboard players operation vx int += stemp_x int
scoreboard players operation vy int += stemp_y int
scoreboard players operation vz int += stemp_z int