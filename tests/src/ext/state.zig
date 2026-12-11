const abi = @import("../abi.zig");
const state = @import("clap_zig").ext.state;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_state_t, state.Plugin);
    abi.assertCompatible(c.clap_host_state_t, state.Host);
    abi.assertEqualCString(&c.CLAP_EXT_STATE, state.id);
}
