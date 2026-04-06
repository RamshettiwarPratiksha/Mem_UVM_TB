class mem_drv extends uvm_driver#(mem_tx);
  `uvm_component_utils(mem_drv)
  `NEW_COMP
  
  virtual mem_interface vif;
  
  function void build();
    
    uvm_config_db#(virtual mem_interface)::get(this,"","pif",vif);
  endfunction
  
  task run_phase(uvm_phase phase);
   // vif = top.pif;
    forever begin 
      seq_item_port.get_next_item(req);
      req.print();
      drive(req);
      seq_item_port.item_done();
    end
  endtask
  
 task drive(mem_tx tx);
   @(posedge vif.clk_i);
     #1;
     vif.addr_i = tx.addr;
     vif.wr_rd_i = tx.wr_rd;
     vif.valid_i = 1;
     if(tx.wr_rd) vif.wdata_i = tx.data;
     else tx.data = vif.rdata_o;
     
     wait(vif.ready_o);
     @(posedge vif.clk_i);
     vif.valid_i =0;
 endtask
endclass


