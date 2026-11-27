// ***************************************************************************
// ***************************************************************************
// Copyright (C) 2014-2023 Analog Devices, Inc. All rights reserved.
//
// In this HDL repository, there are many different and unique modules, consisting
// of various HDL (Verilog or VHDL) components. The individual modules are
// developed independently, and may be accompanied by separate and unique license
// terms.
//
// The user should read each of these license terms, and understand the
// freedoms and responsibilities that he or she has by using this source/core.
//
// This core is distributed in the hope that it will be useful, but WITHOUT ANY
// WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR
// A PARTICULAR PURPOSE.
//
// Redistribution and use of source or resulting binaries, with or without modification
// of this file, are permitted under one of the following two license terms:
//
//   1. The GNU General Public License version 2 as published by the
//      Free Software Foundation, which can be found in the top level directory
//      of this repository (LICENSE_GPL2), and also online at:
//      <https://www.gnu.org/licenses/old-licenses/gpl-2.0.html>
//
// OR
//
//   2. An ADI specific BSD license, which can be found in the top level directory
//      of this repository (LICENSE_ADIBSD), and also on-line at:
//      https://github.com/analogdevicesinc/hdl/blob/master/LICENSE_ADIBSD
//      This will allow to generate bit files and not release the source code,
//      as long as it attaches to an ADI device.
//
// ***************************************************************************
// ***************************************************************************

`timescale 1ns/100ps

module system_top (

	inout   [14:0]  ddr_addr,
	inout   [ 2:0]  ddr_ba,
	inout           ddr_cas_n,
	inout           ddr_ck_n,
	inout           ddr_ck_p,
	inout           ddr_cke,
	inout           ddr_cs_n,
	inout   [ 3:0]  ddr_dm,
	inout   [31:0]  ddr_dq,
	inout   [ 3:0]  ddr_dqs_n,
	inout   [ 3:0]  ddr_dqs_p,
	inout           ddr_odt,
	inout           ddr_ras_n,
	inout           ddr_reset_n,
	inout           ddr_we_n,

	inout           fixed_io_ddr_vrn,
	inout           fixed_io_ddr_vrp,
	inout   [31:0]  fixed_io_mio,
	inout           fixed_io_ps_clk,
	inout           fixed_io_ps_porb,
	inout           fixed_io_ps_srstb,

	inout           iic_scl,
	inout           iic_sda,

	input           rx_clk_in,
	input           rx_frame_in,
	input   [11:0]  rx_data_in,
	output          tx_clk_out,
	output          tx_frame_out,
	output  [11:0]  tx_data_out,

	output          enable,
	output          txnrx,
	input           clk_out,

	inout           gpio_resetb,
	inout           gpio_en_agc,
	inout   [ 3:0]  gpio_ctl,
	inout   [ 7:0]  gpio_status,

    output          spi_csn,
	output          spi_clk,
	output          spi_mosi,
	input           spi_miso,

	output          pl_spi_clk_o,
	output          pl_spi_mosi,
	input           pl_spi_miso,
	
	output 		  clk_sel,
	output		  en_vctcxo,
	output		  en_vcc_plclk,
	output		  en_fan,
	
	input clk,//50M clock
	input rst_n,//resetn
	output dac_clk,//dac clock1
	output dac_dout,//dac data1
	output dac_sync//dac cs1
  
);
  // internal signals

  wire    [16:0]  gpio_i;
  wire    [16:0]  gpio_o;
  wire    [16:0]  gpio_t;

  // instantiations

  ad_iobuf #(
    .DATA_WIDTH(14)
  ) i_iobuf (
    .dio_t (gpio_t[13:0]),
    .dio_i (gpio_o[13:0]),
    .dio_o (gpio_i[13:0]),
    .dio_p ({ gpio_resetb,        // 13:13
              gpio_en_agc,        // 12:12
              gpio_ctl,           // 11: 8
              gpio_status}));     //  7: 0

  assign gpio_i[16:14] = gpio_o[16:14];
  assign clk_sel=1'b1;
  assign en_vctcxo=1'b1;
  assign en_vcc_plclk=1'b1;
  assign en_fan=1'b1;
  system_wrapper i_system_wrapper (
    .ddr_addr (ddr_addr),
    .ddr_ba (ddr_ba),
    .ddr_cas_n (ddr_cas_n),
    .ddr_ck_n (ddr_ck_n),
    .ddr_ck_p (ddr_ck_p),
    .ddr_cke (ddr_cke),
    .ddr_cs_n (ddr_cs_n),
    .ddr_dm (ddr_dm),
    .ddr_dq (ddr_dq),
    .ddr_dqs_n (ddr_dqs_n),
    .ddr_dqs_p (ddr_dqs_p),
    .ddr_odt (ddr_odt),
    .ddr_ras_n (ddr_ras_n),
    .ddr_reset_n (ddr_reset_n),
    .ddr_we_n (ddr_we_n),
    .enable (enable),
    .fixed_io_ddr_vrn (fixed_io_ddr_vrn),
    .fixed_io_ddr_vrp (fixed_io_ddr_vrp),
    .fixed_io_mio (fixed_io_mio),
    .fixed_io_ps_clk (fixed_io_ps_clk),
    .fixed_io_ps_porb (fixed_io_ps_porb),
    .fixed_io_ps_srstb (fixed_io_ps_srstb),
    .gpio_i (gpio_i),
    .gpio_o (gpio_o),
    .gpio_t (gpio_t),
    .iic_main_scl_io (iic_scl),
    .iic_main_sda_io (iic_sda),
    .rx_clk_in (rx_clk_in),
    .rx_data_in (rx_data_in),
    .rx_frame_in (rx_frame_in),

    .spi0_clk_i (1'b0),
    .spi0_clk_o (spi_clk),
    .spi0_csn_0_o (spi_csn),
    .spi0_csn_1_o (),
    .spi0_csn_2_o (),
    .spi0_csn_i (1'b1),
    .spi0_sdi_i (spi_miso),
    .spi0_sdo_i (1'b0),
    .spi0_sdo_o (spi_mosi),

    .spi_clk_i(1'b0),
    .spi_clk_o(pl_spi_clk_o),
    .spi_csn_i(1'b1),
    .spi_csn_o(),
    .spi_sdi_i(pl_spi_miso),
    .spi_sdo_i(1'b0),
    .spi_sdo_o(pl_spi_mosi),

    .tx_clk_out (tx_clk_out),
    .tx_data_out (tx_data_out),
    .tx_frame_out (tx_frame_out),
    .txnrx (txnrx),
    .up_enable (gpio_o[15]),
    .up_txnrx (gpio_o[16]));

parameter DAC_OUT=12'd1861;
 reg  spi_clk_reg;
 reg [1:0]counter_div_clk_reg;
 assign dac_clk=spi_clk_reg;
 
 always @(posedge clk, negedge rst_n) begin
    if(!rst_n)begin
        spi_clk_reg<=1'b0;
        counter_div_clk_reg<='d0;
    end
    else begin
        if(counter_div_clk_reg<'d3)counter_div_clk_reg<=counter_div_clk_reg+1'b1;
        else begin
            counter_div_clk_reg<='d0;
            spi_clk_reg<=~spi_clk_reg;
        end
    end
end
 //parameter define
//spi sample BIT state
parameter SPI_STATE_IDLE='d0;
parameter SPI_STATE_BIT1='d1;
parameter SPI_STATE_BIT2='d2;
parameter SPI_STATE_BIT3='d3;
parameter SPI_STATE_BIT4='d4;
parameter SPI_STATE_BIT5='d5;
parameter SPI_STATE_BIT6='d6;
parameter SPI_STATE_BIT7='d7;
parameter SPI_STATE_BIT8='d8;
parameter SPI_STATE_BIT9='d9;
parameter SPI_STATE_BIT10='d10;
parameter SPI_STATE_BIT11='d11;
parameter SPI_STATE_BIT12='d12;
parameter SPI_STATE_BIT13='d13;
parameter SPI_STATE_BIT14='d14;
parameter SPI_STATE_BIT15='d15;
parameter SPI_STATE_BIT16='d16;
parameter SPI_STATE_STOP='d17;
//spi data width 16bit
parameter  SPI_DATA_WIDTH='d16;
//reg define
reg [4:0]state_spi_reg; 
reg [15:0]dac_reg;
reg dac_dout_reg;
reg spi_sync_reg;
reg output_done_reg;
 
assign dac_dout=dac_dout_reg;
assign dac_sync=spi_sync_reg;
//state machine，output 16bit spi seral data
always @(posedge dac_clk, negedge rst_n) begin
    if(!rst_n)begin
        state_spi_reg<=SPI_STATE_IDLE;
        dac_reg<='d0;
        spi_sync_reg<='b0;
        dac_dout_reg<=1'b0;
        output_done_reg<=1'b0;
    end
    else begin
        case(state_spi_reg)//空闲，拉高 sync
        SPI_STATE_IDLE:begin
            state_spi_reg<=SPI_STATE_BIT1;
            dac_reg<={2'b00,DAC_OUT,2'b00};
            spi_sync_reg<='b1;
            dac_dout_reg<=1'b0;
            output_done_reg<='b0;
        end
        SPI_STATE_BIT1:begin//BIT1输出，同时拉低sync
            state_spi_reg<=SPI_STATE_BIT2;
            dac_dout_reg<=dac_reg[15];
            spi_sync_reg<='b0;
        end
        SPI_STATE_BIT2:begin
            state_spi_reg<=SPI_STATE_BIT3;
            dac_dout_reg<=dac_reg[14];
        end
         SPI_STATE_BIT3:begin
            state_spi_reg<=SPI_STATE_BIT4;
            dac_dout_reg<=dac_reg[13];
        end
        SPI_STATE_BIT4:begin
            state_spi_reg<=SPI_STATE_BIT5;
            dac_dout_reg<=dac_reg[12];
        end       
         SPI_STATE_BIT5:begin
            state_spi_reg<=SPI_STATE_BIT6;
            dac_dout_reg<=dac_reg[11];
        end
        SPI_STATE_BIT6:begin
            state_spi_reg<=SPI_STATE_BIT7;
            dac_dout_reg<=dac_reg[10];
        end
         SPI_STATE_BIT7:begin
            state_spi_reg<=SPI_STATE_BIT8;
            dac_dout_reg<=dac_reg[9];
        end
        SPI_STATE_BIT8:begin
            state_spi_reg<=SPI_STATE_BIT9;
            dac_dout_reg<=dac_reg[8];
        end   
         SPI_STATE_BIT9:begin
            state_spi_reg<=SPI_STATE_BIT10;
            dac_dout_reg<=dac_reg[7];
        end
        SPI_STATE_BIT10:begin
            state_spi_reg<=SPI_STATE_BIT11;
            dac_dout_reg<=dac_reg[6];
        end
         SPI_STATE_BIT11:begin
            state_spi_reg<=SPI_STATE_BIT12;
            dac_dout_reg<=dac_reg[5];
        end
        SPI_STATE_BIT12:begin
            state_spi_reg<=SPI_STATE_BIT13;
            dac_dout_reg<=dac_reg[4];
        end       
         SPI_STATE_BIT13:begin
            state_spi_reg<=SPI_STATE_BIT14;
            dac_dout_reg<=dac_reg[3];
        end
        SPI_STATE_BIT14:begin
            state_spi_reg<=SPI_STATE_BIT15;
            dac_dout_reg<=dac_reg[2];
        end
         SPI_STATE_BIT15:begin
            state_spi_reg<=SPI_STATE_BIT16;
            dac_dout_reg<=dac_reg[1];
        end
        SPI_STATE_BIT16:begin
            state_spi_reg<=SPI_STATE_STOP;
            dac_dout_reg<=dac_reg[0];
        end 
        SPI_STATE_STOP:begin//停止，拉高sync
            state_spi_reg<=SPI_STATE_IDLE;
            spi_sync_reg<='b1;
            dac_dout_reg<=1'b0;
            output_done_reg<='b1;
        end                   
        default:;
        endcase
    end
end      

endmodule
