const std = @import("std");

// Although we could use a random name for the build file, Zig conventionally uses build.zig
// We'll create the build file with the standard name but explain how to rename it randomly if needed

pub fn build(b: *std.Build) void {
    // Standard release options allow the person running `zig build` to select between Debug, ReleaseSafe, ReleaseFast, and ReleaseSmall.
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Create a step for the executable
    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = b.path("hello.zig"),
        .target = target,
        .optimize = optimize,
    });

    // Register the executable as a step
    b.installArtifact(exe);

    // Create a run step for the executable
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());

    // Add the run step as an option
    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);

    // Add the executable to the build
    const exe_unit_tests = b.addTest(.{
        .root_source_file = b.path("hello.zig"),
        .target = target,
        .optimize = optimize,
    });

    const run_exe_unit_tests = b.addRunArtifact(exe_unit_tests);

    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&run_exe_unit_tests.step);
}