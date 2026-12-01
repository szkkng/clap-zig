const abi = @import("abi.zig");
const clap = @import("clap_zig");
const raw = @import("raw");
const testing = @import("std").testing;

comptime {
    abi.assertCompatible(raw.clap_color_t, clap.Color);
}

test "transparent color" {
    try testing.expectEqual(raw.CLAP_COLOR_TRANSPARENT.alpha, clap.Color.transparent.alpha);
    try testing.expectEqual(raw.CLAP_COLOR_TRANSPARENT.red, clap.Color.transparent.red);
    try testing.expectEqual(raw.CLAP_COLOR_TRANSPARENT.green, clap.Color.transparent.green);
    try testing.expectEqual(raw.CLAP_COLOR_TRANSPARENT.blue, clap.Color.transparent.blue);
}
