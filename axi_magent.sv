class axi_magent extends uvm_agent;
	`uvm_component_utils(axi_magent)
	`NEW_COMP
	axi_driver drv;
	axi_sqr sqr;
	axi_monitor mon;
	axi_coverage cov;

function void build();
	drv=axi_driver::type_id::create("drv",this);
	sqr=axi_sqr::type_id::create("sqr",this);
	mon=axi_monitor::type_id::create("mon",this);	
	cov=axi_coverage::type_id::create("cov",this);
endfunction

function void connect();
	drv.seq_item_port.connect(sqr.seq_item_export);
  mon.ap_port.connect(cov.analysis_export); 
endfunction
endclass
