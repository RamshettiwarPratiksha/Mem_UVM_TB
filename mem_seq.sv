class mem_seq_wr_rd extends uvm_sequence#(mem_tx);
  `uvm_object_utils(mem_seq_wr_rd)
  mem_tx tx;
  
`NEW_OBJ
  
  task body();
    
    `uvm_do_with(req,{req.wr_rd == 1;});
      tx = new req;
    `uvm_do_with(req,{req.wr_rd == 0; req.addr == tx.addr;});
      
    
  endtask
endclass

class mem_seq_5_wr_rd extends uvm_sequence#(mem_tx);
  `uvm_object_utils(mem_seq_5_wr_rd)
  mem_tx req,tx_q[$],tx;
  
`NEW_OBJ
  
  task body();
    
    repeat(5) begin
    `uvm_do_with(req,{req.wr_rd == 1;});
      tx = new req;
      tx_q.push_back(tx);
    end
    
      repeat(5) begin
        tx =  new();
        tx = tx_q.pop_front();;
      `uvm_do_with(req,{req.wr_rd == 0; req.addr == tx.addr;});
      end
    
  endtask
endclass



