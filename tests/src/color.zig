const abi = @import("abi.zig");
const Color = @import("clap_zig").Color;
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(raw.clap_color_t, Color);
    assert(raw.CLAP_COLOR_TRANSPARENT.alpha == Color.transparent.alpha);
    assert(raw.CLAP_COLOR_TRANSPARENT.red == Color.transparent.red);
    assert(raw.CLAP_COLOR_TRANSPARENT.green == Color.transparent.green);
    assert(raw.CLAP_COLOR_TRANSPARENT.blue == Color.transparent.blue);
}
