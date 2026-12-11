const abi = @import("../abi.zig");
const state = @import("clap_zig").ext.state;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_plugin_state_t, state.Plugin);
    abi.assertCompatible(raw.clap_host_state_t, state.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_STATE, state.id);
}
