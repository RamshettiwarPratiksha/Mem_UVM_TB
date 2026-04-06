class mem_rd_wr_test extends uvm_test;
  `uvm_component_utils(mem_rd_wr_test);
  mem_env env;
  int no_of_tx;
  `NEW_COMP

  function void build();
    env = mem_env::type_id::create("env",this);
    uvm_config_db#(int)::set(this,"*","no_of_tx",5);
  endfunction

  function void end_of_elaboration();
    uvm_top.print_topology();
   // uvm_factory::get().print();
  endfunction
 
  task run_phase(uvm_phase phase);
    mem_seq_5_wr_rd seq;
    seq = mem_seq_5_wr_rd::type_id::create("seq");
    
    phase.raise_objection(this);
    phase.phase_done.set_drain_time(this,200);
    seq.start(env.agent.sqr);
    phase.drop_objection(this);
    
  endtask

  
endclass


class mem_rd_wr_err_test extends mem_rd_wr_test;
  `uvm_component_utils(mem_rd_wr_err_test);
  `NEW_COMP
  function void build();
    super.build();
    set_type_override("mem_tx","mem_tx_err");
  endfunction
endclass