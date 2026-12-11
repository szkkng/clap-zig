const abi = @import("abi.zig");
const clap = @import("clap_zig");
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_entry_t, clap.PluginEntry);
}
