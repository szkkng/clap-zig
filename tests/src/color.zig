const abi = @import("abi.zig");
const Color = @import("clap_zig").Color;
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(c.clap_color_t, Color);
    assert(c.CLAP_COLOR_TRANSPARENT.alpha == Color.transparent.alpha);
    assert(c.CLAP_COLOR_TRANSPARENT.red == Color.transparent.red);
    assert(c.CLAP_COLOR_TRANSPARENT.green == Color.transparent.green);
    assert(c.CLAP_COLOR_TRANSPARENT.blue == Color.transparent.blue);
}
