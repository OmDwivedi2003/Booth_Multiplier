// Datapath for Booth Multiplier
// This block contains registers, adder/subtractor and shift logic

module booth_datapath(
    input clk,
    input reset,
    input load,
    input add,
    input sub,
    input shift,
    input [3:0] multiplicand,
    input [3:0] multiplier,
    output reg q0,
    output reg q_1,
    output reg [7:0] product
);

reg [3:0] A;   // Accumulator
reg [3:0] Q;   // Multiplier register
reg [3:0] M;   // Multiplicand register

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        A <= 0;
        Q <= 0;
        M <= 0;
        q_1 <= 0;
    end
    else if(load)
    begin
        // Load initial values before multiplication starts
        A <= 0;
        Q <= multiplier;
        M <= multiplicand;
        q_1 <= 0;
    end
    else
    begin
        // Perform addition if controller gives add signal
        if(add)
            A <= A + M;

        // Perform subtraction when required
        else if(sub)
            A <= A - M;

        // Arithmetic right shift of {A,Q,Q-1}
        if(shift)
        begin
            {A,Q,q_1} <= {A[3],A,Q};
        end
    end
end

// q0 is current LSB of multiplier register
always @(*)
begin
    q0 = Q[0];
end

// Final product formed by concatenating A and Q
always @(*)
begin
    product = {A,Q};
end

endmodule


// Controller for Booth multiplier
// It decides when to add, subtract or shift

module booth_controller(
    input clk,
    input reset,
    input q0,
    input q_1,
    output reg add,
    output reg sub,
    output reg shift,
    output reg load
);

reg [2:0] count;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        count <= 0;
        load <= 1;
    end
    else
    begin
        load <= 0;

        // Booth decision logic
        if({q0,q_1} == 2'b01)
        begin
            add <= 1;
            sub <= 0;
        end
        else if({q0,q_1} == 2'b10)
        begin
            add <= 0;
            sub <= 1;
        end
        else
        begin
            add <= 0;
            sub <= 0;
        end

        shift <= 1;

        // keep track of number of iterations
        count <= count + 1;
    end
end

endmodule



// Top module connects datapath and controller

module booth_multiplier_top(
    input clk,
    input reset,
    input [3:0] multiplicand,
    input [3:0] multiplier,
    output [7:0] product
);

wire add;
wire sub;
wire shift;
wire load;

wire q0;
wire q_1;

// Instantiate datapath
booth_datapath DP(
    .clk(clk),
    .reset(reset),
    .load(load),
    .add(add),
    .sub(sub),
    .shift(shift),
    .multiplicand(multiplicand),
    .multiplier(multiplier),
    .q0(q0),
    .q_1(q_1),
    .product(product)
);

// Instantiate controller
booth_controller CTRL(
    .clk(clk),
    .reset(reset),
    .q0(q0),
    .q_1(q_1),
    .add(add),
    .sub(sub),
    .shift(shift),
    .load(load)
);

endmodule
