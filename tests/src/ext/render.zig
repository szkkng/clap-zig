const abi = @import("../abi.zig");
const render = @import("clap_zig").ext.render;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_render_t, render.Plugin);
    assert(std.mem.eql(u8, raw.CLAP_EXT_RENDER[0..], render.id));

    const Mode = render.Mode;
    assert(raw.CLAP_RENDER_REALTIME == @backingInt(Mode.realtime));
    assert(raw.CLAP_RENDER_OFFLINE == @backingInt(Mode.offline));
}
