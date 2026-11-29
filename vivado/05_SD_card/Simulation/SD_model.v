/*------------------------------
Author: OpenSourceSDRLab
Data: 2025-09-07
Code: UTF-8
Version: Vivado 2023.1
Function: V1.0: SD card model
-------------------------------*/

module sd_spi_slave
(
    input  wire i_clk,     // system clock for synchronizing edges (e.g. 50 MHz)
    input  wire i_rst_n,   // active-low reset

    input  wire i_sclk,    // SPI clock from master
    input  wire i_cs_n,    // chip select (active low)
    input  wire i_mosi,    // master out -> slave in
    output reg  o_miso     // slave out -> master in
);

wire	spi_clk_pos;
wire	spi_clk_neg;

reg				mosi_1d 	= 	1'd0;
reg				spi_clk_1d	=	1'd0;

reg		[15:0]	spi_clk_pos_cnt	;
reg		[15:0]	spi_clk_neg_cnt	;

reg		[47:0]	data_temp		;
reg		[39:0]	data_reply		;
reg		[47:0]	data_rec		;

assign spi_clk_pos = i_sclk & ~spi_clk_1d;
assign spi_clk_neg = ~i_sclk & spi_clk_1d;

always @(posedge i_clk) begin
	mosi_1d <= i_mosi;
	spi_clk_1d <= i_sclk;
end

always @(posedge i_clk or negedge i_rst_n) begin
	if (~i_rst_n)
		spi_clk_pos_cnt <= 16'd0;
	else if (i_cs_n)
		spi_clk_pos_cnt <= 16'd0;
	else
		begin
			if (spi_clk_pos)
				spi_clk_pos_cnt <= spi_clk_pos_cnt + 1'd1;
			else
				spi_clk_pos_cnt <= spi_clk_pos_cnt;
		end
end

always @(posedge i_clk or negedge i_rst_n) begin
	if (~i_rst_n)
		spi_clk_neg_cnt <= 16'd0;
	else if (i_cs_n)
		spi_clk_neg_cnt <= 16'd0;
	else if (~i_cs_n)
		begin
			if (spi_clk_neg && spi_clk_pos_cnt >= 48)
				spi_clk_neg_cnt <= spi_clk_neg_cnt + 1'd1;
			else
				spi_clk_neg_cnt <= spi_clk_neg_cnt;
		end
end

always @(posedge i_clk or negedge i_rst_n) begin
	if (~i_rst_n)
		data_temp <= 48'd0;
	else if (i_cs_n)
		data_temp <= 48'd0;
	else if (~i_cs_n)
		begin
			if (spi_clk_pos)
				data_temp <= {data_temp[46:0],i_mosi};
			else
				data_temp <= data_temp;
		end
	else
		data_temp <= data_temp;
end

always @(posedge i_clk or negedge i_rst_n) begin
	if (~i_rst_n)
		data_rec <= 48'd0;
	else if (spi_clk_pos_cnt == 16'd48)
		data_rec <= data_temp;
	else
		data_rec <= data_rec;
end

//Initialise the SD card
always @(posedge i_clk or negedge i_rst_n) begin
	if (~i_rst_n)
		data_reply <= 40'd0;
	else
		begin
			case (data_rec)
				48'h40_00_00_00_00_95:	//CMD0
					begin
						data_reply <= {8'h01,32'd0};
					end
				48'h48_00_00_01_aa_87:	//CMD 8
					begin
						data_reply <= {8'h01,32'd0};
					end
				48'h77_00_00_00_00_ff:	//CMD 55
					begin
						data_reply <= {8'h01,32'd0};
					end
				48'h69_40_00_00_00_ff: //CMD 41
					begin
						data_reply <= {8'h00,32'd0};
					end
				48'h50_00_00_02_00_ff: //CMD16
					begin
						data_reply <= {8'h00,32'd0};
					end
				default: data_reply <= data_reply;
			endcase
		end
end

always @(posedge i_clk or negedge i_rst_n) begin
	if (~i_rst_n)
		o_miso <= 1'b1;
	else if (i_cs_n)
		o_miso <= 1'b1;
	else if (~i_cs_n && spi_clk_pos_cnt >= 48)
		begin
			if (spi_clk_neg)
				o_miso <= data_reply[39 - spi_clk_neg_cnt];
			else
				o_miso <= o_miso;
		end
	else
		o_miso <= o_miso;
end


endmodule