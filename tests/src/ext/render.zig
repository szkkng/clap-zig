const abi = @import("../abi.zig");
const render = @import("clap_zig").ext.render;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_render_t, render.Plugin);
    assert(std.mem.eql(u8, c.CLAP_EXT_RENDER[0..], render.id));

    const Mode = render.Mode;
    assert(c.CLAP_RENDER_REALTIME == @backingInt(Mode.realtime));
    assert(c.CLAP_RENDER_OFFLINE == @backingInt(Mode.offline));
}
