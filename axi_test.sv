class axi_test extends uvm_test;
	`uvm_component_utils(axi_test)
	`NEW_COMP
  axi_env env;

function void build();
	env=axi_env::type_id::create("env",this);
endfunction
  
function void end_of_elaboration();
	uvm_top.print_topology();
endfunction 

  

  
  function void report();
    `uvm_info("*******COVERAGE********",$sformatf("PERCENTAGE=%0f",env.magen.cov.cg.get_coverage()),UVM_MEDIUM)
  endfunction
endclass




class test_wr_rd extends axi_test;
  `uvm_component_utils(test_wr_rd)
	`NEW_COMP



  
  task run_phase(uvm_phase phase);
  	seq_wr_rd seq;
    seq=seq_wr_rd::type_id::create("seq");
    phase.raise_objection(this);
    seq.start(env.magen.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,100);
  endtask

endclass


class test_out_of_order extends axi_test;
  `uvm_component_utils(test_out_of_order)
	`NEW_COMP

  task run_phase(uvm_phase phase);
  	seq_out_of_order seq;
    seq=seq_out_of_order::type_id::create("seq");
    phase.raise_objection(this);
    seq.start(env.magen.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,100);
  endtask
endclass

class test_wrap extends axi_test;
  `uvm_component_utils(test_wrap)
	`NEW_COMP

  task run_phase(uvm_phase phase);
  	seq_wrap seq;
    seq=seq_wrap::type_id::create("seq");
    phase.raise_objection(this);
    seq.start(env.magen.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,100);
  endtask
endclass


class test_fixed extends axi_test;
  `uvm_component_utils(test_fixed)
	`NEW_COMP

  task run_phase(uvm_phase phase);
  	seq_fixed seq;
    seq=seq_fixed::type_id::create("seq");
    phase.raise_objection(this);
    seq.start(env.magen.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,100);
  endtask
endclass

