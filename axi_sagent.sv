class axi_sagent extends uvm_agent;
	`uvm_component_utils(axi_sagent)
	axi_monitor mon;
	axi_responder resp;
	`NEW_COMP

function void build();
	mon=axi_monitor::type_id::create("mon",this);	
	resp=axi_responder::type_id::create("resp",this);
endfunction
endclass
