const abi = @import("../abi.zig");
const state_context = @import("clap_zig").ext.state_context;
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_state_context_t, state_context.Plugin);
    abi.assertEqualCString(&raw.CLAP_EXT_STATE_CONTEXT, state_context.id);

    const Type = state_context.Type;
    assert(raw.CLAP_STATE_CONTEXT_FOR_PRESET == @backingInt(Type.preset));
    assert(raw.CLAP_STATE_CONTEXT_FOR_DUPLICATE == @backingInt(Type.duplicate));
    assert(raw.CLAP_STATE_CONTEXT_FOR_PROJECT == @backingInt(Type.project));
}
