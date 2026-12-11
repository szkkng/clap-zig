const abi = @import("../abi.zig");
const state = @import("clap_zig").ext.state;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_state_t, state.Plugin);
    abi.assertCompatible(raw.clap_host_state_t, state.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_STATE[0..], state.id));
}
