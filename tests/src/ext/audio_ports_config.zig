const abi = @import("../abi.zig");
const audio_ports_config = @import("clap_zig").ext.audio_ports_config;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_audio_ports_config_t, audio_ports_config.Config);
    abi.assertCompatible(raw.clap_plugin_audio_ports_config_t, audio_ports_config.Plugin);
    abi.assertCompatible(raw.clap_host_audio_ports_config_t, audio_ports_config.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_AUDIO_PORTS_CONFIG, audio_ports_config.id);
}
