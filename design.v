module memory(clk_i,rst_i,addr_i,wdata_i,rdata_o,wr_rd_i,valid_i,ready_o);
  
 //1KB, WIDTH=16
  
 parameter WIDTH=16;
 parameter DEPTH=8;
 parameter ADDR_WIDTH=$clog2(DEPTH);
  
 // inputs and outputs
  
  input logic clk_i,rst_i;
  input logic [ADDR_WIDTH-1:0] addr_i;
  input logic [WIDTH-1:0] wdata_i;
  input logic wr_rd_i,valid_i;
  
  output logic [WIDTH-1:0] rdata_o;
  output logic ready_o;
  
  //1KB memory, 16 bit width
  reg [WIDTH-1:0] mem[DEPTH-1:0]; //64*16 = 1KB
 
  //In clocked sequential logic, you must use non-blocking (<=).
  
  always @(posedge clk_i) begin //{
    if(rst_i == 1) begin //{
      for(int i=0;i<DEPTH; i++) mem[i]<=0;
      rdata_o <= 0;
      ready_o <= 0;
    end //}
    else begin//{
      ready_o <= 0;
      if(valid_i==1) begin//{
       ready_o <= 1;
       if(wr_rd_i==1) mem[addr_i] <= wdata_i;
      else rdata_o <= mem[addr_i];
     end//}
    end //}
  end//}
  
  
endmodule