const abi = @import("../abi.zig");
const audio_ports_config_info = @import("clap_zig").ext.audio_ports_config_info;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_audio_ports_config_info_t, audio_ports_config_info.Plugin);
    abi.assertEqualCString(&c.CLAP_EXT_AUDIO_PORTS_CONFIG_INFO, audio_ports_config_info.id);
    abi.assertEqualCString(&c.CLAP_EXT_AUDIO_PORTS_CONFIG_INFO_COMPAT, audio_ports_config_info.id_compat);
}
