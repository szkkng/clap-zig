const abi = @import("../abi.zig");
const plugin = @import("clap_zig").factory.plugin;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_plugin_factory_t, plugin.Factory);
    abi.assertEqualCString(&raw.CLAP_PLUGIN_FACTORY_ID, plugin.id);
}
