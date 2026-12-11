const abi = @import("../abi.zig");
const render = @import("clap_zig").ext.render;
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_render_t, render.Plugin);
    abi.assertEqualCString(&c.CLAP_EXT_RENDER, render.id);

    const Mode = render.Mode;
    assert(c.CLAP_RENDER_REALTIME == @backingInt(Mode.realtime));
    assert(c.CLAP_RENDER_OFFLINE == @backingInt(Mode.offline));
}
