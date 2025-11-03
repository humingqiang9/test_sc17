// Example of error handling in Zig using union enums
const std = @import("std");

// Define a custom error set
const MyErrors = error{
    FileNotFound,
    PermissionDenied,
    OutOfMemory,
};

// Define a union enum for result type
const Result = union(enum) {
    ok: i32,
    err: MyErrors,
};

// Another example with a more complex result
const ComplexResult = union(enum) {
    success: []const u8,
    error: MyErrors,
    invalid_input: []const u8, // Additional case-specific data
};

// Function that demonstrates error handling
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyErrors.OutOfMemory }; // Using a fake error for division by zero
    }
    return Result{ .ok = a / b };
}

// Function that returns complex result
fn processData(input: []const u8) ComplexResult {
    if (input.len == 0) {
        return ComplexResult{ .error = MyErrors.FileNotFound };
    }
    
    if (std.mem.eql(u8, input, "bad")) {
        return ComplexResult{ .invalid_input = "Input was invalid" };
    }
    
    return ComplexResult{ .success = "Processed successfully" };
}

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Example 1: Simple division with error handling
    const result1 = divide(10, 2);
    switch (result1) {
        .ok => |value| try stdout.print("Division result: {d}\n", .{value}),
        .err => |err| try stdout.print("Error in division: {}\n", .{err}),
    }
    
    // Example 2: Division by zero
    const result2 = divide(10, 0);
    switch (result2) {
        .ok => |value| try stdout.print("Division result: {d}\n", .{value}),
        .err => |err| try stdout.print("Error in division: {}\n", .{err}),
    }
    
    // Example 3: Complex result handling
    const result3 = processData("good");
    switch (result3) {
        .success => |msg| try stdout.print("Success: {s}\n", .{msg}),
        .error => |err| try stdout.print("Error: {}\n", .{err}),
        .invalid_input => |msg| try stdout.print("Invalid input: {s}\n", .{msg}),
    }
    
    // Example 4: Invalid input
    const result4 = processData("bad");
    switch (result4) {
        .success => |msg| try stdout.print("Success: {s}\n", .{msg}),
        .error => |err| try stdout.print("Error: {}\n", .{err}),
        .invalid_input => |msg| try stdout.print("Invalid input: {s}\n", .{msg}),
    }
    
    // Example 5: Empty input
    const result5 = processData("");
    switch (result5) {
        .success => |msg| try stdout.print("Success: {s}\n", .{msg}),
        .error => |err| try stdout.print("Error: {}\n", .{err}),
        .invalid_input => |msg| try stdout.print("Invalid input: {s}\n", .{msg}),
    }
}