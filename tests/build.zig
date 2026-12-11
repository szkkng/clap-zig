const std = @import("std");
const Translator = @import("translate_c").Translator;

pub fn build(b: *std.Build) void {
    const optimize = b.standardOptimizeOption(.{});

    const test_step = b.step("test", "Check the CLAP ABI for every supported target");
    for (targets) |query| {
        const target = b.resolveTargetQuery(query);
        const translator: Translator = .init(b.dependency("translate_c", .{}), .{
            .c_source_file = b.dependency("clap", .{}).path("include/clap/clap.h"),
            .target = target,
            .optimize = optimize,
        });
        const tests = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path("src/root.zig"),
                .target = target,
                .optimize = optimize,
                .imports = &.{
                    .{ .name = "clap_zig", .module = b.dependency("clap_zig", .{}).module("clap_zig") },
                    .{ .name = "clap_c", .module = translator.mod },
                },
            }),
        });
        test_step.dependOn(&tests.step);
    }
}

const targets = [_]std.Target.Query{
    .{ .cpu_arch = .x86_64, .os_tag = .windows },
    .{ .cpu_arch = .x86, .os_tag = .windows },
    .{ .cpu_arch = .aarch64, .os_tag = .windows },
    .{ .cpu_arch = .x86_64, .os_tag = .macos },
    .{ .cpu_arch = .aarch64, .os_tag = .macos },
    .{ .cpu_arch = .x86_64, .os_tag = .linux },
    .{ .cpu_arch = .x86, .os_tag = .linux },
    .{ .cpu_arch = .aarch64, .os_tag = .linux },
};
