library verilog;
use verilog.vl_types.all;
entity multiplier is
    port(
        r3              : out    vl_logic;
        b0              : in     vl_logic;
        a1              : in     vl_logic;
        a0              : in     vl_logic;
        b1              : in     vl_logic;
        r2              : out    vl_logic;
        r1              : out    vl_logic;
        r0              : out    vl_logic
    );
end multiplier;
