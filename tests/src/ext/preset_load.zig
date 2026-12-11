const abi = @import("../abi.zig");
const preset_load = @import("clap_zig").ext.preset_load;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_preset_load_t, preset_load.Plugin);
    abi.assertCompatible(c.clap_host_preset_load_t, preset_load.Host);
    abi.assertEqualCString(&c.CLAP_EXT_PRESET_LOAD, preset_load.id);
    abi.assertEqualCString(&c.CLAP_EXT_PRESET_LOAD_COMPAT, preset_load.id_compat);
}
