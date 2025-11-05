library verilog;
use verilog.vl_types.all;
entity multiplierCa2_vlg_sample_tst is
    port(
        a0              : in     vl_logic;
        a1              : in     vl_logic;
        b0              : in     vl_logic;
        b1              : in     vl_logic;
        CLK             : in     vl_logic;
        s               : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end multiplierCa2_vlg_sample_tst;
