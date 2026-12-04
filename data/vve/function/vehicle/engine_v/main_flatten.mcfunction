#vve:vehicle/engine_v/main_flatten
# 新发动机水平推进主程序(前进速度贪婪，动力损耗)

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
execute store result score stemp_dx int \
	store result score stemp_dy int \
	store result score stemp_dz int \
	run scoreboard players operation stemp_abs int *= stemp_sign int

# 计算增量分量
scoreboard players operation stemp_dx int *= kvec_x int
scoreboard players operation stemp_dz int *= kvec_z int
scoreboard players operation stemp_dx int /= 10000 int
scoreboard players operation stemp_dz int /= 10000 int

scoreboard players operation vx int += stemp_dx int
scoreboard players operation vz int += stemp_dz int