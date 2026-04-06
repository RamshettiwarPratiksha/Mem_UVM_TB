class mem_env extends uvm_env;
  `uvm_component_utils(mem_env);
  mem_agent agent;
  mem_scbd scbd;

  `NEW_COMP

  function void build();
    agent = mem_agent::type_id::create("agent",this);
    scbd = mem_scbd::type_id::create("scbd",this);
  endfunction

  function void connect();
  endfunction

endclass