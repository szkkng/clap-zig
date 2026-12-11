const abi = @import("../abi.zig");
const state = @import("clap_zig").ext.state;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_state_t, state.Plugin);
    abi.assertCompatible(c.clap_host_state_t, state.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_STATE[0..], state.id));
}
