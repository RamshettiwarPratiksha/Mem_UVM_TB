class mem_agent extends uvm_agent;
  mem_drv drv;
  mem_sqr sqr;
  mem_mon mon;
  
  `uvm_component_utils(mem_agent);
  `NEW_COMP
  
  function void build();
    drv = mem_drv::type_id::create("drv",this);
    sqr = mem_sqr::type_id::create("sqr",this);
    mon = mem_mon::type_id::create("mon",this);
  endfunction
  
  function void connect();
    drv.seq_item_port.connect(sqr.seq_item_export);
  endfunction
  
endclass