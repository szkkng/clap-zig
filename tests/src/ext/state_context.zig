const abi = @import("../abi.zig");
const state_context = @import("clap_zig").ext.state_context;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_state_context_t, state_context.Plugin);
    assert(std.mem.eql(u8, c.CLAP_EXT_STATE_CONTEXT[0..], state_context.id));

    const Type = state_context.Type;
    assert(c.CLAP_STATE_CONTEXT_FOR_PRESET == @backingInt(Type.preset));
    assert(c.CLAP_STATE_CONTEXT_FOR_DUPLICATE == @backingInt(Type.duplicate));
    assert(c.CLAP_STATE_CONTEXT_FOR_PROJECT == @backingInt(Type.project));
}
