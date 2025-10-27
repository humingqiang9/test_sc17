// Testbench for 4-bit Adder
module test_four_bit_adder;

    // Inputs
    reg [3:0] a, b;
    reg cin;
    
    // Outputs
    wire [3:0] sum;
    wire cout;
    
    // Instantiate the 4-bit adder
    four_bit_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );
    
    // Test the adder with various inputs
    initial begin
        // Test case 1: 0 + 0 + 0 = 0
        a = 4'b0000;
        b = 4'b0000;
        cin = 1'b0;
        #10;
        $display("Test 1: %d + %d + %d = %d (cout = %d)", a, b, cin, sum, cout);
        
        // Test case 2: 1 + 1 + 0 = 2
        a = 4'b0001;
        b = 4'b0001;
        cin = 1'b0;
        #10;
        $display("Test 2: %d + %d + %d = %d (cout = %d)", a, b, cin, sum, cout);
        
        // Test case 3: 5 + 3 + 0 = 8
        a = 4'b0101;
        b = 4'b0011;
        cin = 1'b0;
        #10;
        $display("Test 3: %d + %d + %d = %d (cout = %d)", a, b, cin, sum, cout);
        
        // Test case 4: 7 + 8 + 0 = 15
        a = 4'b0111;
        b = 4'b1000;
        cin = 1'b0;
        #10;
        $display("Test 4: %d + %d + %d = %d (cout = %d)", a, b, cin, sum, cout);
        
        // Test case 5: 8 + 8 + 0 = 16 (with carry)
        a = 4'b1000;
        b = 4'b1000;
        cin = 1'b0;
        #10;
        $display("Test 5: %d + %d + %d = %d (cout = %d)", a, b, cin, sum, cout);
        
        // Test case 6: 15 + 1 + 0 = 16 (with carry)
        a = 4'b1111;
        b = 4'b0001;
        cin = 1'b0;
        #10;
        $display("Test 6: %d + %d + %d = %d (cout = %d)", a, b, cin, sum, cout);
        
        // Test case 7: 15 + 1 + 1 = 17 (with carry)
        a = 4'b1111;
        b = 4'b0001;
        cin = 1'b1;
        #10;
        $display("Test 7: %d + %d + %d = %d (cout = %d)", a, b, cin, sum, cout);
        
        // Test case 8: 10 + 7 + 1 = 18 (with carry)
        a = 4'b1010;
        b = 4'b0111;
        cin = 1'b1;
        #10;
        $display("Test 8: %d + %d + %d = %d (cout = %d)", a, b, cin, sum, cout);
        
        $finish;
    end

endmodule