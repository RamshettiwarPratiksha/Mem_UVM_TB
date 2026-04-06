class mem_tx extends uvm_sequence_item;
  
  
  rand bit wr_rd;
  rand bit [15:0] data;
  rand bit [2:0] addr;
  
  `uvm_object_utils_begin(mem_tx)
    `uvm_field_int(wr_rd,UVM_ALL_ON)
    `uvm_field_int(addr,UVM_ALL_ON)
    `uvm_field_int(data,UVM_ALL_ON)
  `uvm_object_utils_end
 
 `NEW_OBJ
  
endclass

class mem_tx_err extends mem_tx;
  mem_tx tx;
  
  `uvm_object_utils_begin(mem_tx_err)
    `uvm_field_int(wr_rd,UVM_ALL_ON)
    `uvm_field_int(addr,UVM_ALL_ON)
    `uvm_field_int(data,UVM_ALL_ON)
  `uvm_object_utils_end
 
 `NEW_OBJ
  
  constraint tx_addr{
    
    addr inside {[3:6]};
    
  }
  
endclass