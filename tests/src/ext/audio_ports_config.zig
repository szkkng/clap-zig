const abi = @import("../abi.zig");
const audio_ports_config = @import("clap_zig").ext.audio_ports_config;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_audio_ports_config_t, audio_ports_config.Config);
    abi.assertCompatible(raw.clap_plugin_audio_ports_config_t, audio_ports_config.Plugin);
    abi.assertCompatible(raw.clap_host_audio_ports_config_t, audio_ports_config.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_AUDIO_PORTS_CONFIG[0..], audio_ports_config.id));
}
