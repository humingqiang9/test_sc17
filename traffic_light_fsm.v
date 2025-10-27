// Traffic Light Controller using Finite State Machine
// Designed for a simple intersection with North-South and East-West traffic

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal (active high)
    input wire pedestrian,    // Pedestrian request button
    output reg [2:0] ns_light, // North-South light (R=3'b001, Y=3'b010, G=3'b100)
    output reg [2:0] ew_light  // East-West light (R=3'b001, Y=3'b010, G=3'b100)
);

    // Define states for the traffic light FSM
    typedef enum logic [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011,  // North-South Red, East-West Yellow
        PED_WAIT  = 3'b100   // Both Red for pedestrian crossing
    } state_t;

    state_t current_state, next_state;

    // Counter for timing control
    reg [23:0] counter;  // 24-bit counter for timing
    parameter NS_GREEN_TIME  = 24'd5000000;  // 5 seconds at 1MHz clock
    parameter YELLOW_TIME    = 24'd2000000;  // 2 seconds at 1MHz clock
    parameter EW_GREEN_TIME  = 24'd5000000;  // 5 seconds at 1MHz clock
    parameter PED_CROSS_TIME = 24'd7000000;  // 7 seconds for pedestrian crossing

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                // Reset counter when state changes
                counter <= 24'd0;
            end
            else begin
                // Increment counter
                counter <= counter + 1;
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                if (pedestrian || counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            end
            
            EW_GREEN: begin
                if (pedestrian || counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (counter >= YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            end
            
            PED_WAIT: begin
                if (counter >= PED_CROSS_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = PED_WAIT;
            end
            
            default: next_state = NS_GREEN;
        endcase
    end

    // Output logic - set traffic lights based on current state
    always_comb begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b100;  // Green
                ew_light = 3'b001;  // Red
            end
            
            NS_YELLOW: begin
                ns_light = 3'b010;  // Yellow
                ew_light = 3'b001;  // Red
            end
            
            EW_GREEN: begin
                ns_light = 3'b001;  // Red
                ew_light = 3'b100;  // Green
            end
            
            EW_YELLOW: begin
                ns_light = 3'b001;  // Red
                ew_light = 3'b010;  // Yellow
            end
            
            PED_WAIT: begin
                ns_light = 3'b001;  // Red
                ew_light = 3'b001;  // Red
            end
            
            default: begin
                ns_light = 3'b001;  // Default to Red
                ew_light = 3'b001;  // Default to Red
            end
        endcase
    end

endmodule