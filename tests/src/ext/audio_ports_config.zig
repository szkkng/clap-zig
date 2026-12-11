const abi = @import("../abi.zig");
const audio_ports_config = @import("clap_zig").ext.audio_ports_config;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_audio_ports_config_t, audio_ports_config.Config);
    abi.assertCompatible(c.clap_plugin_audio_ports_config_t, audio_ports_config.Plugin);
    abi.assertCompatible(c.clap_host_audio_ports_config_t, audio_ports_config.Host);
    abi.assertEqualCString(&c.CLAP_EXT_AUDIO_PORTS_CONFIG, audio_ports_config.id);
}
