const abi = @import("../abi.zig");
const plugin = @import("clap_zig").factory.plugin;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_factory_t, plugin.Factory);
    abi.assertEqualCString(&c.CLAP_PLUGIN_FACTORY_ID, plugin.id);
}
