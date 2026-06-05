module apb_slave (

    input               PCLK,
    input               PRESETn,

    input               PSEL,
    input               PENABLE,
    input               PWRITE,

    input      [31:0]   PADDR,
    input      [31:0]   PWDATA,

    output reg [31:0]   PRDATA,
    output              PREADY

);

reg [31:0] CONTROL_REG;
reg [31:0] STATUS_REG;
reg [31:0] DATA_REG;
reg [31:0] VERSION_REG;

assign PREADY = 1'b1;


always @(posedge PCLK or negedge PRESETn)
begin

    if(!PRESETn)
    begin
        CONTROL_REG <= 32'h00000000;
        STATUS_REG  <= 32'h00000000;
        DATA_REG    <= 32'h00000000;
        VERSION_REG <= 32'h00010000;
    end

    else
    begin

      
        STATUS_REG[0] <= CONTROL_REG[0];

        if(PSEL && PENABLE && PWRITE)
        begin

            case(PADDR)

                32'h00000000:
                    CONTROL_REG <= PWDATA;

                32'h00000004:
                    STATUS_REG <= PWDATA;

                32'h00000008:
                    DATA_REG <= PWDATA;

                32'h0000000C:
                    ; 

                default:
                    ;

            endcase

        end

    end

end



always @(*)
begin

    if(PSEL && PENABLE && !PWRITE)
    begin

        case(PADDR)

            32'h00000000:
                PRDATA = CONTROL_REG;

            32'h00000004:
                PRDATA = STATUS_REG;

            32'h00000008:
                PRDATA = DATA_REG;

            32'h0000000C:
                PRDATA = VERSION_REG;

            default:
                PRDATA = 32'h00000000;

        endcase

    end

    else
    begin
        PRDATA = 32'h00000000;
    end

end

endmodule