set proj_name "fifo_sim"
set proj_dir  [file normalize [file dirname [info script]]]
set src_dir   [file normalize "$proj_dir/../src"]
set tb_dir    [file normalize "$proj_dir/../tb"]

create_project $proj_name $proj_dir/$proj_name -part xc7a35tcpg236-1 -force

add_files -norecurse $src_dir/fifo.v
add_files -norecurse -fileset sim_1 $tb_dir/fifo_tb.sv

set_property top fifo_tb [get_filesets sim_1]
set_property top_lib xil_defaultlib [get_filesets sim_1]

launch_simulation
run 50000ns
