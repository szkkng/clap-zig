const abi = @import("../abi.zig");
const render = @import("clap_zig").ext.render;
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_render_t, render.Plugin);
    abi.assertEqualCString(&raw.CLAP_EXT_RENDER, render.id);

    const Mode = render.Mode;
    assert(raw.CLAP_RENDER_REALTIME == @backingInt(Mode.realtime));
    assert(raw.CLAP_RENDER_OFFLINE == @backingInt(Mode.offline));
}
