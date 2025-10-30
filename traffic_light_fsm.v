// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with RED, YELLOW, GREEN lights
// States: RED_ONLY, GREEN_ONLY, YELLOW_ONLY
// Timing: RED=30s, GREEN=20s, YELLOW=5s (using slower clock for demonstration)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal
    output reg [2:0] lights   // 3-bit output: [2]=RED, [1]=YELLOW, [0]=GREEN
);

    // Define states for the FSM
    parameter RED_ONLY = 3'b001;
    parameter GREEN_ONLY = 3'b010;
    parameter YELLOW_ONLY = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Counter for timing control (assuming 1Hz effective clock)
    reg [5:0] counter;  // 6-bit counter for up to 63 cycles
    parameter RED_TIME = 6'd30;    // RED light duration
    parameter GREEN_TIME = 6'd20;  // GREEN light duration
    parameter YELLOW_TIME = 6'd5;  // YELLOW light duration
    
    // State register: synchronous with clock
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_ONLY;
            counter <= 6'd0;
        end else begin
            if (counter == 0) begin
                current_state <= next_state;
                case (next_state)
                    RED_ONLY: counter <= RED_TIME;
                    GREEN_ONLY: counter <= GREEN_TIME;
                    YELLOW_ONLY: counter <= YELLOW_TIME;
                    default: counter <= RED_TIME;
                endcase
            end else begin
                counter <= counter - 1;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            RED_ONLY: next_state = GREEN_ONLY;
            GREEN_ONLY: next_state = YELLOW_ONLY;
            YELLOW_ONLY: next_state = RED_ONLY;
            default: next_state = RED_ONLY;
        endcase
    end
    
    // Output logic - determine which lights are on based on current state
    always @(*) begin
        case (current_state)
            RED_ONLY: lights = 3'b100;      // RED only
            GREEN_ONLY: lights = 3'b010;    // GREEN only  
            YELLOW_ONLY: lights = 3'b001;   // YELLOW only
            default: lights = 3'b100;       // Default to RED
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk, reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation (1Hz for demonstration)
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1KHz clock, results in 1Hz effective for counter
    end
    
    // Test sequence
    initial begin
        $display("Time, State, Lights (R Y G)");
        reset = 1;
        #1000;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #100000;
        $finish;
    end
    
    // Monitor outputs
    always @(posedge clk) begin
        if (!reset) begin
            case (lights)
                3'b100: $display("%0t, RED_ONLY, %b", $time, lights);
                3'b010: $display("%0t, GREEN_ONLY, %b", $time, lights);
                3'b001: $display("%0t, YELLOW_ONLY, %b", $time, lights);
                default: $display("%0t, UNKNOWN, %b", $time, lights);
            endcase
        end
    end
    
endmodule