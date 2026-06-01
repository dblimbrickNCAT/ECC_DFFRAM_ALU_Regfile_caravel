set ::env(IO_SYNC) 0

create_clock -name clk -period $::env(CLOCK_PERIOD)

set dffram_en_setup 3.80
set dffram_en_hold  0.32
set_output_delay -max $dffram_en_setup -clock [get_clocks clk] [get_ports ram_en]
set_output_delay -min [expr -1 * $dffram_en_hold] -clock [get_clocks clk] [get_ports ram_en]

set dffram_we_setup 3.80
set dffram_we_hold  0.38
set_output_delay -max $dffram_we_setup -clock [get_clocks clk] [get_ports {ram_we[*]}]
set_output_delay -min [expr -1 * $dffram_we_hold] -clock [get_clocks clk] [get_ports {ram_we[*]}]

set dffram_addr_setup 4.21
set dffram_addr_hold  0.49
set_output_delay -max $dffram_addr_setup -clock [get_clocks clk] [get_ports {ram_addr[*]}]
set_output_delay -min [expr -1 * $dffram_addr_hold] -clock [get_clocks clk] [get_ports {ram_addr[*]}]

set dffram_din_setup 4.13
set dffram_din_hold  0.33
set_output_delay -max $dffram_din_setup -clock [get_clocks clk] [get_ports {ram_din[*]}]
set_output_delay -min [expr -1 * $dffram_din_hold] -clock [get_clocks clk] [get_ports {ram_din[*]}]

set dffram_dout_clk2q_max 14.0
set dffram_dout_clk2q_min 12.5
set_input_delay -max $dffram_dout_clk2q_max -clock [get_clocks clk] [get_ports {ram_dout[*]}]
set_input_delay -min $dffram_dout_clk2q_min -clock [get_clocks clk] [get_ports {ram_dout[*]}]

set_input_transition -max 0.5 [get_ports {ram_dout[*]}]
set_input_transition -min 0.1 [get_ports {ram_dout[*]}]

set_input_delay 1.0 -clock [get_clocks clk] [get_ports {la_data_in[*]}]
set_output_delay 1.0 -clock [get_clocks clk] [get_ports {la_data_out[*]}]

set_load 0.19 [all_outputs]
