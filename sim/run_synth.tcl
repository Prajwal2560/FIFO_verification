set proj_name "fifo_synth"
set proj_dir  [file normalize [file dirname [info script]]]
set src_dir   [file normalize "$proj_dir/../src"]

create_project $proj_name $proj_dir/$proj_name -part xc7a35tcpg236-1 -force

add_files -norecurse $src_dir/fifo.v
set_property top fifo [get_filesets sources_1]

synth_design -top fifo
report_utilization -file utilization_synth.rpt
report_timing_summary -file timing_synth.rpt

open_run synth_1
