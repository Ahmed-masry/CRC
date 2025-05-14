`timescale 1ns/1ps

module CRC_tb;
  
parameter     CLOCK_PERIOD      = 100;
parameter     tests             = 'd10;
parameter     test_width        = 8;

reg           CLK_tb,RST_tb;
reg           active_tb,Data_tb;
reg [7:0]     seed_tb;
wire          valid_tb,CRC_out_tb;

reg [test_width-1:0] Data_test [tests-1:0];
reg [test_width-1:0] expec_out [tests-1:0]; 

integer op;

////////////////////////////////////////////////////////
/////////////////// DUT Instantation ///////////////////
////////////////////////////////////////////////////////

CRC DUT(
.CLK(CLK_tb),
.RST(RST_tb),
.active(active_tb),
.Data(Data_tb),
.seed(seed_tb),
.valid(valid_tb),
.CRC_out(CRC_out_tb)
);

////////////////////////////////////////////////////////
////////////////// Clock Generator  ////////////////////
////////////////////////////////////////////////////////

always #(CLOCK_PERIOD/2) CLK_tb = ~CLK_tb;

////////////////////////////////////////////////////////
////////////////// initial block /////////////////////// 
////////////////////////////////////////////////////////

initial 
  begin
    $dumpfile("CRC.vcd");
    $dumpvars;
    
    $readmemh ("DATA_h.txt",Data_test);
    $readmemh ("expec_out_h.txt",expec_out);
    
    initialize();
    
    for (op=0; op<tests; op=op+1)
      begin
        do_op(Data_test[op]);
        check(expec_out[op],op);
      end
        
        #(10*CLOCK_PERIOD)
        $stop;
  end
    
////////////////////////////////////////////////////////
/////////////////////// TASKS //////////////////////////
////////////////////////////////////////////////////////

task initialize;
  begin
    seed_tb    = 8'hD8;
    CLK_tb     =1'b0;
    RST_tb     =1'b0;
    active_tb  =1'b0;
    Data_tb    =1'b0;
  end
endtask

task reset;
    begin
      RST_tb = 1'b1;
      #(CLOCK_PERIOD)
      RST_tb = 1'b0;
      #(CLOCK_PERIOD)
      RST_tb = 1'b1;
    end
endtask

task do_op;
  input [7:0] Data_in;
  integer i;
    begin
      reset();
      active_tb=1'b1;
      
      for (i=0; i<test_width; i=i+1)
        begin
          Data_tb = Data_in[i];
          #(CLOCK_PERIOD);
        end
      
      active_tb=1'b0;
    end
endtask

task check;
  input [7:0]  exp_out;
  input [3:0]  oper;
  reg   [7:0]  gen_out;
  integer      k;
  begin
    
    @(posedge valid_tb);
    for (k=0; k<8; k=k+1)
        begin
          #(CLOCK_PERIOD)
          gen_out[k] = CRC_out_tb;
        end
    
    if(gen_out==exp_out)
          $display("testcase of op =%d passed",oper);
    else   
          $display("testcase of op =%d failed",oper);
  
  end
 endtask
 
endmodule