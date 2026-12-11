const abi = @import("../abi.zig");
const preset_load = @import("clap_zig").ext.preset_load;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_plugin_preset_load_t, preset_load.Plugin);
    abi.assertCompatible(raw.clap_host_preset_load_t, preset_load.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_PRESET_LOAD, preset_load.id);
    abi.assertEqualCString(&raw.CLAP_EXT_PRESET_LOAD_COMPAT, preset_load.id_compat);
}
