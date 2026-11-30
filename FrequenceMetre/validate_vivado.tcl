open_project FrequenceMetre.xpr
foreach sim_top {freq_sel_tb clk_div_tb meas_window_tb bcd_counter_tb data_latch_tb latch_main_tb top_frequency_meter_tb} {
    set_property top $sim_top [get_filesets sim_1]
    update_compile_order -fileset sim_1
    launch_simulation -simset sim_1 -mode behavioral
    run 20 us
    close_sim -force
}
update_compile_order -fileset sources_1
reset_run synth_1
reset_run impl_1
launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1
set run_status [get_property STATUS [get_runs impl_1]]
puts "FINAL_IMPL_STATUS=$run_status"
if {![string match "*Complete*" $run_status]} {
    error "Implementation did not complete successfully: $run_status"
}
close_project
exit
