/*------------------------------
Data: 2025-08-30
Code: UTF-8
Version: Vivado 2023.1
Function: V1.0: UART transmitter
-------------------------------*/


module uart_tx
#(
    parameter CLK_FREQ = 50000000,               //System clock frequency
    parameter UART_BPS = 115200                  //UART baud rate
)
(
    input               clk         , //System clock
    input               rst_n       , //System reset, active low
    input               uart_tx_en  , //UART transmit enable
    input     [7:0]     uart_tx_data, //UART data to transmit
    output  reg         uart_txd    , //UART transmit pin
    output  reg         uart_tx_busy  //Transmitter busy
    );

//parameter define
localparam BAUD_CNT_MAX = CLK_FREQ/UART_BPS; //Count BPS_CNT system clocks to obtain the baud rate

//reg define
reg  [7:0]  tx_data_t;  //Transmit data register
reg  [3:0]  tx_cnt   ;  //Transmitted bit counter
reg  [15:0] baud_cnt ;  //Baud rate counter

//*****************************************************
//**                    main code
//*****************************************************

//When uart_tx_en is high, latch the parallel data and raise BUSY
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        tx_data_t <= 8'b0;
        uart_tx_busy <= 1'b0;
    end
    //On transmit enable, latch the data and raise BUSY
    else if(uart_tx_en) begin
        tx_data_t <= uart_tx_data;
        uart_tx_busy <= 1'b1;
    end
    //Stop transmitting at the end of the stop bit
    else if(tx_cnt == 4'd9 && baud_cnt == BAUD_CNT_MAX - 1) begin
        tx_data_t <= 8'b0;     //Clear the transmit data register
        uart_tx_busy <= 1'b0;  //and release BUSY
    end
    else begin
        tx_data_t <= tx_data_t;
        uart_tx_busy <= uart_tx_busy;
    end
end

//Baud rate counter
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        baud_cnt <= 16'd0;
    else if(uart_tx_en)  
        baud_cnt <= 16'd0;      
    //While transmitting, baud_cnt counts cyclically
    else if(uart_tx_busy) begin
        if(baud_cnt < BAUD_CNT_MAX - 1'b1)
            baud_cnt <= baud_cnt + 16'b1;
        else 
            baud_cnt <= 16'd0; //Clear after one baud period
    end    
    else
        baud_cnt <= 16'd0;     //Clear the counter when transmission ends
end

//Update tx_cnt
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        tx_cnt <= 4'd0;
    else if(uart_tx_en)  
        tx_cnt <= 16'd0;         
    else if(uart_tx_busy) begin             //tx_cnt counts only while transmitting
        if(baud_cnt == BAUD_CNT_MAX - 1'b1) //When baud_cnt reaches one baud period
            tx_cnt <= tx_cnt + 1'b1;        //Increment the transmitted bit counter
        else
            tx_cnt <= tx_cnt;
    end
    else
        tx_cnt <= 4'd0;                     //Clear the counter when transmission ends
end

//Drive the UART TX pin according to tx_cnt
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        uart_txd <= 1'b1;
    else if(uart_tx_busy) begin
        case(tx_cnt) 
            4'd0 : uart_txd <= 1'b0        ; //Start bit
            4'd1 : uart_txd <= tx_data_t[0]; //Data LSB
            4'd2 : uart_txd <= tx_data_t[1];
            4'd3 : uart_txd <= tx_data_t[2];
            4'd4 : uart_txd <= tx_data_t[3];
            4'd5 : uart_txd <= tx_data_t[4];
            4'd6 : uart_txd <= tx_data_t[5];
            4'd7 : uart_txd <= tx_data_t[6];
            4'd8 : uart_txd <= tx_data_t[7]; //Data MSB
            4'd9 : uart_txd <= 1'b1        ; //Stop bit
            default : uart_txd <= 1'b1;
        endcase
    end
    else
        uart_txd <= 1'b1;                    //TX pin is high when idle
end
endmodule
