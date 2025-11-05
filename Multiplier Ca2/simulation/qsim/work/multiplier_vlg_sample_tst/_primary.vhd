library verilog;
use verilog.vl_types.all;
entity multiplier_vlg_sample_tst is
    port(
        a0              : in     vl_logic;
        a1              : in     vl_logic;
        b0              : in     vl_logic;
        b1              : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end multiplier_vlg_sample_tst;
