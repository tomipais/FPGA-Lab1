library verilog;
use verilog.vl_types.all;
entity LAB1top is
    port(
        A               : in     vl_logic;
        B               : in     vl_logic;
        CIN             : in     vl_logic;
        COUT            : out    vl_logic;
        s               : out    vl_logic
    );
end LAB1top;
