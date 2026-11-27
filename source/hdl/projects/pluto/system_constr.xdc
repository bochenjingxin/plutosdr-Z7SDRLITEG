# constraints
# ad9361 (SWAP == 0x1)

set_property -dict {PACKAGE_PIN W17  IOSTANDARD LVCMOS25} [get_ports rx_clk_in]
set_property -dict {PACKAGE_PIN W16  IOSTANDARD LVCMOS25} [get_ports rx_frame_in]
set_property -dict {PACKAGE_PIN AB20 IOSTANDARD LVCMOS25} [get_ports {rx_data_in[0]}]
set_property -dict {PACKAGE_PIN AB19 IOSTANDARD LVCMOS25} [get_ports {rx_data_in[1]}]
set_property -dict {PACKAGE_PIN AB21 IOSTANDARD LVCMOS25} [get_ports {rx_data_in[2]}]
set_property -dict {PACKAGE_PIN AA21 IOSTANDARD LVCMOS25} [get_ports {rx_data_in[3]}]
set_property -dict {PACKAGE_PIN Y21  IOSTANDARD LVCMOS25} [get_ports {rx_data_in[4]}]
set_property -dict {PACKAGE_PIN Y20  IOSTANDARD LVCMOS25} [get_ports {rx_data_in[5]}]
set_property -dict {PACKAGE_PIN AB22 IOSTANDARD LVCMOS25} [get_ports {rx_data_in[6]}]
set_property -dict {PACKAGE_PIN AA22 IOSTANDARD LVCMOS25} [get_ports {rx_data_in[7]}]
set_property -dict {PACKAGE_PIN W21  IOSTANDARD LVCMOS25} [get_ports {rx_data_in[8]}]
set_property -dict {PACKAGE_PIN W20  IOSTANDARD LVCMOS25} [get_ports {rx_data_in[9]}]
set_property -dict {PACKAGE_PIN V20  IOSTANDARD LVCMOS25} [get_ports {rx_data_in[10]}]
set_property -dict {PACKAGE_PIN U20  IOSTANDARD LVCMOS25} [get_ports {rx_data_in[11]}]

set_property -dict {PACKAGE_PIN Y18  IOSTANDARD LVCMOS25} [get_ports tx_clk_out]
set_property -dict {PACKAGE_PIN Y19  IOSTANDARD LVCMOS25} [get_ports tx_frame_out]
set_property -dict {PACKAGE_PIN AB17 IOSTANDARD LVCMOS25} [get_ports {tx_data_out[0]}]
set_property -dict {PACKAGE_PIN AA17 IOSTANDARD LVCMOS25} [get_ports {tx_data_out[1]}]
set_property -dict {PACKAGE_PIN AB16 IOSTANDARD LVCMOS25} [get_ports {tx_data_out[2]}]
set_property -dict {PACKAGE_PIN AA16 IOSTANDARD LVCMOS25} [get_ports {tx_data_out[3]}]
set_property -dict {PACKAGE_PIN W13  IOSTANDARD LVCMOS25} [get_ports {tx_data_out[4]}]
set_property -dict {PACKAGE_PIN V13  IOSTANDARD LVCMOS25} [get_ports {tx_data_out[5]}]
set_property -dict {PACKAGE_PIN Y15  IOSTANDARD LVCMOS25} [get_ports {tx_data_out[6]}]
set_property -dict {PACKAGE_PIN W15  IOSTANDARD LVCMOS25} [get_ports {tx_data_out[7]}]
set_property -dict {PACKAGE_PIN AA14 IOSTANDARD LVCMOS25} [get_ports {tx_data_out[8]}]
set_property -dict {PACKAGE_PIN Y14  IOSTANDARD LVCMOS25} [get_ports {tx_data_out[9]}]
set_property -dict {PACKAGE_PIN V17  IOSTANDARD LVCMOS25} [get_ports {tx_data_out[10]}]
set_property -dict {PACKAGE_PIN U17  IOSTANDARD LVCMOS25} [get_ports {tx_data_out[11]}]


set_property -dict {PACKAGE_PIN U6 IOSTANDARD LVCMOS25}   [get_ports {gpio_status[0]}]
set_property -dict {PACKAGE_PIN U5 IOSTANDARD LVCMOS25}   [get_ports {gpio_status[1]}]
set_property -dict {PACKAGE_PIN AB11 IOSTANDARD LVCMOS25} [get_ports {gpio_status[2]}]
set_property -dict {PACKAGE_PIN Y11 IOSTANDARD LVCMOS25}  [get_ports {gpio_status[3]}]
set_property -dict {PACKAGE_PIN W7 IOSTANDARD LVCMOS25}   [get_ports {gpio_status[4]}]
set_property -dict {PACKAGE_PIN AA8 IOSTANDARD LVCMOS25}  [get_ports {gpio_status[5]}]
set_property -dict {PACKAGE_PIN V10 IOSTANDARD LVCMOS25}  [get_ports {gpio_status[6]}]
set_property -dict {PACKAGE_PIN AB7 IOSTANDARD LVCMOS25}  [get_ports {gpio_status[7]}]

set_property -dict {PACKAGE_PIN Y8 IOSTANDARD LVCMOS25} [get_ports   {gpio_ctl[0]}]
set_property -dict {PACKAGE_PIN AA9 IOSTANDARD LVCMOS25} [get_ports  {gpio_ctl[1]}]
set_property -dict {PACKAGE_PIN AA11 IOSTANDARD LVCMOS25} [get_ports {gpio_ctl[2]}]
set_property -dict {PACKAGE_PIN AB10 IOSTANDARD LVCMOS25} [get_ports {gpio_ctl[3]}]


set_property -dict {PACKAGE_PIN AA12 IOSTANDARD LVCMOS25} [get_ports gpio_en_agc]
set_property -dict {PACKAGE_PIN AB6 IOSTANDARD LVCMOS25}  [get_ports gpio_resetb]
set_property -dict {PACKAGE_PIN AB12 IOSTANDARD LVCMOS25} [get_ports enable]
set_property -dict {PACKAGE_PIN AB5 IOSTANDARD LVCMOS25}  [get_ports txnrx]
set_property -dict {PACKAGE_PIN V7 IOSTANDARD LVCMOS25}   [get_ports spi_clk]
set_property -dict {PACKAGE_PIN AB1 IOSTANDARD LVCMOS25}  [get_ports spi_mosi]
set_property -dict {PACKAGE_PIN U10 IOSTANDARD LVCMOS25}  [get_ports spi_miso]
set_property PACKAGE_PIN AB4 [get_ports spi_csn]
set_property IOSTANDARD LVCMOS25 [get_ports spi_csn]
set_property PULLUP true [get_ports spi_csn]


set_property PACKAGE_PIN Y4 [get_ports iic_scl]
set_property IOSTANDARD LVCMOS25 [get_ports iic_scl]
set_property PULLUP true [get_ports iic_scl]
set_property PACKAGE_PIN AA4 [get_ports iic_sda]
set_property IOSTANDARD LVCMOS25 [get_ports iic_sda]
set_property PULLUP true [get_ports iic_sda]

set_property -dict {PACKAGE_PIN R6 IOSTANDARD LVCMOS25} [get_ports pl_spi_clk_o]
set_property -dict {PACKAGE_PIN T4 IOSTANDARD LVCMOS25} [get_ports pl_spi_miso]
set_property -dict {PACKAGE_PIN U4 IOSTANDARD LVCMOS25} [get_ports pl_spi_mosi]

set_property -dict {PACKAGE_PIN Y6 IOSTANDARD LVCMOS25} [get_ports clk_out]

set_property -dict {PACKAGE_PIN M21 IOSTANDARD LVCMOS33} [get_ports en_vctcxo]
set_property -dict {PACKAGE_PIN J18 IOSTANDARD LVCMOS33} [get_ports en_vcc_plclk]
set_property -dict {PACKAGE_PIN L21 IOSTANDARD LVCMOS33} [get_ports clk_sel]
set_property -dict {PACKAGE_PIN K21 IOSTANDARD LVCMOS33} [get_ports en_fan]

set_property IOSTANDARD LVCMOS33 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports dac_clk]
set_property IOSTANDARD LVCMOS33 [get_ports dac_sync]
set_property IOSTANDARD LVCMOS33 [get_ports dac_dout]

set_property PACKAGE_PIN M19 [get_ports clk]
set_property PACKAGE_PIN M17 [get_ports rst_n]
set_property PACKAGE_PIN N19 [get_ports dac_clk]
set_property PACKAGE_PIN N20 [get_ports dac_sync]
set_property PACKAGE_PIN R21 [get_ports dac_dout]

create_clock -period 16.270 -name rx_clk [get_ports rx_clk_in]

# probably gone in 2016.4

create_clock -period 10.000 -name clk_fpga_0 [get_pins {i_system_wrapper/system_i/sys_ps7/inst/PS7_i/FCLKCLK[0]}]
create_clock -period 5.000 -name clk_fpga_1 [get_pins {i_system_wrapper/system_i/sys_ps7/inst/PS7_i/FCLKCLK[1]}]

create_clock -period 40.000 -name spi0_clk [get_pins -hier */EMIOSPI0SCLKO]

set_input_jitter clk_fpga_0 0.3
set_input_jitter clk_fpga_1 0.15


set_false_path -from [get_pins {i_system_wrapper/system_i/axi_ad9361/inst/i_rx/i_up_adc_common/up_adc_gpio_out_int_reg[0]/C}]
set_false_path -from [get_pins {i_system_wrapper/system_i/axi_ad9361/inst/i_tx/i_up_dac_common/up_dac_gpio_out_int_reg[0]/C}]


