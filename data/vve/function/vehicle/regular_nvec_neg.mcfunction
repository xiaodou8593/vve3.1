#vve:vehicle/regular_nvec_neg
# vve:vehicle/_regular调用

tellraw @a {"text":"[vve:regular]: nvec_y neg","color":"red"}
tellraw @a ["debug_v: ",{"score":{"name":"debug_vx","objective":"int"}},", ",{"score":{"name":"debug_vy","objective":"int"}},", ",{"score":{"name":"debug_vz","objective":"int"}}]
tellraw @a ["debug_n: ",{"score":{"name":"debug_nx","objective":"int"}},", ",{"score":{"name":"debug_ny","objective":"int"}},", ",{"score":{"name":"debug_nz","objective":"int"}}]
function math:nvec/_print