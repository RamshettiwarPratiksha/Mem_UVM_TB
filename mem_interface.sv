interface mem_interface(input logic clk_i,rst_i);

  parameter WIDTH=16;
  parameter DEPTH=8;
  parameter ADDR_WIDTH=$clog2(DEPTH);
  
  logic [ADDR_WIDTH-1:0] addr_i;
  logic [WIDTH-1:0] wdata_i;
  logic wr_rd_i,valid_i;
  
  logic [WIDTH-1:0] rdata_o;
  logic ready_o;

endinterface