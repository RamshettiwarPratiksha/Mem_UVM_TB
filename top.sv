  `include "uvm_pkg.sv"
   import uvm_pkg::*;
  `include "mem_interface.sv"
  `include "mem_common.sv"
  `include "mem_tx.sv"
  `include "mem_seq.sv"
  `include "mem_drv.sv"
  `include "mem_mon.sv"
  `include "mem_sqr.sv"
  `include "mem_agent.sv"
  `include "mem_scbd.sv"
  `include "mem_env.sv"
  `include "test_lib.sv"
  
  module top;

    bit clk_i;
    bit rst_i;
    
    initial begin
      forever begin
        #5 clk_i=~clk_i;
      end
    end
    
    mem_interface pif(clk_i,rst_i);
    
    memory dut(.clk_i(pif.clk_i),.rst_i(pif.rst_i),.addr_i(pif.addr_i),.wdata_i(pif.wdata_i),.rdata_o(pif.rdata_o),.wr_rd_i(pif.wr_rd_i),.valid_i(pif.valid_i),.ready_o(pif.ready_o));
    
   
    
    initial begin
      uvm_config_db#(virtual mem_interface)::set(uvm_root::get(),"*","pif",pif);
      
      run_test("mem_rd_wr_err_test");
    end

    initial begin
      $dumpfile("dump.vcd");
      $dumpvars;
    end
  
  endmodule