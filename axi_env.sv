class axi_env extends uvm_env;
	`uvm_component_utils(axi_env)
	axi_magent magen;
	axi_sagent sagen;
  	axi_scoreboard sbd;
	`NEW_COMP

function void build();
	magen=axi_magent::type_id::create("magen",this);
	sagen=axi_sagent::type_id::create("sagen",this);
  	sbd=axi_scoreboard::type_id::create("sbd",this);
endfunction
  
  function void connect();
    magen.mon.ap_port.connect(sbd.a_imp);
  endfunction


endclass
