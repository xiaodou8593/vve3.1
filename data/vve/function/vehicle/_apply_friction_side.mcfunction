#vve:vehicle/_apply_fiction_side
# 载具侧向抓地摩擦
# 输入<friction_response,int,1w>

# 分离出前进速度
execute store result score stemp_v int run compute default float vve:vehicle/_calc_forward_v
scoreboard players operation stemp_kx int = kvec_x int
scoreboard players operation stemp_ky int = kvec_y int
scoreboard players operation stemp_kz int = kvec_z int
scoreboard players operation stemp_kx int *= stemp_v int
scoreboard players operation stemp_ky int *= stemp_v int
scoreboard players operation stemp_kz int *= stemp_v int
execute if score stemp_kx int matches ..-1 run scoreboard players add stemp_kx int 9999
execute if score stemp_ky int matches ..-1 run scoreboard players add stemp_ky int 9999
execute if score stemp_kz int matches ..-1 run scoreboard players add stemp_kz int 9999
scoreboard players operation stemp_kx int /= 10000 int
scoreboard players operation stemp_ky int /= 10000 int
scoreboard players operation stemp_kz int /= 10000 int
scoreboard players operation vx int -= stemp_kx int
scoreboard players operation vy int -= stemp_ky int
scoreboard players operation vz int -= stemp_kz int

# 速度缩放
scoreboard players operation vx int *= friction_response int
scoreboard players operation vy int *= friction_response int
scoreboard players operation vz int *= friction_response int
execute if score vx int matches ..-1 run scoreboard players add vx int 9999
execute if score vy int matches ..-1 run scoreboard players add vy int 9999
execute if score vz int matches ..-1 run scoreboard players add vz int 9999
scoreboard players operation vx int /= 10000 int
scoreboard players operation vy int /= 10000 int
scoreboard players operation vz int /= 10000 int

# 合并前进速度
scoreboard players operation vx int += stemp_kx int
scoreboard players operation vy int += stemp_ky int
scoreboard players operation vz int += stemp_kz int

# 角速度缩放
execute store result score angular_len int run compute default float vve:object/_apply_friction_al 1000000

# 角速度分量缩放
execute store result score angular_x int run compute default float vve:object/_apply_friction_ax 1000000
execute store result score angular_y int run compute default float vve:object/_apply_friction_ay 1000000
execute store result score angular_z int run compute default float vve:object/_apply_friction_az 1000000