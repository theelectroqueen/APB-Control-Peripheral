`timescale 1ns/1ps

module apb_slave_tb;

reg         PCLK;
reg         PRESETn;

reg         PSEL;
reg         PENABLE;
reg         PWRITE;

reg  [31:0] PADDR;
reg  [31:0] PWDATA;

wire [31:0] PRDATA;
wire        PREADY;

apb_slave DUT (

    .PCLK(PCLK),
    .PRESETn(PRESETn),

    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PWRITE(PWRITE),

    .PADDR(PADDR),
    .PWDATA(PWDATA),

    .PRDATA(PRDATA),
    .PREADY(PREADY)

);


initial
begin
    PCLK = 0;
    forever #5 PCLK = ~PCLK;
end

initial
begin
    $monitor("TIME=%0t ADDR=%h WDATA=%h RDATA=%h",
              $time,PADDR,PWDATA,PRDATA);
end

initial
begin

    PRESETn = 0;

    PSEL    = 0;
    PENABLE = 0;
    PWRITE  = 0;

    PADDR   = 32'h0;
    PWDATA  = 32'h0;

    #20;
    PRESETn = 1;

    #10;

    PSEL   = 1;
    PWRITE = 1;
    PADDR  = 32'h00000000;
    PWDATA = 32'h00000001;

    #10;
    PENABLE = 1;

    #10;
    PSEL    = 0;
    PENABLE = 0;

    #10;

    PSEL   = 1;
    PWRITE = 0;
    PADDR  = 32'h00000000;

    #10;
    PENABLE = 1;

    #10;
    PSEL    = 0;
    PENABLE = 0;

    #10;

    PSEL   = 1;
    PWRITE = 0;
    PADDR  = 32'h00000004;

    #10;
    PENABLE = 1;

    #10;
    PSEL    = 0;
    PENABLE = 0;

    #10;

    PSEL   = 1;
    PWRITE = 1;
    PADDR  = 32'h00000008;
    PWDATA = 32'hDEADBEEF;

    #10;
    PENABLE = 1;

    #10;
    PSEL    = 0;
    PENABLE = 0;

    #10;

    PSEL   = 1;
    PWRITE = 0;
    PADDR  = 32'h00000008;

    #10;
    PENABLE = 1;

    #10;
    PSEL    = 0;
    PENABLE = 0;

    #10;

    PSEL   = 1;
    PWRITE = 0;
    PADDR  = 32'h0000000C;

    #10;
    PENABLE = 1;

    #10;
    PSEL    = 0;
    PENABLE = 0;


    #20;
    $stop;

end

endmodule