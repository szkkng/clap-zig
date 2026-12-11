const abi = @import("../abi.zig");
const audio_ports_config_info = @import("clap_zig").ext.audio_ports_config_info;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_audio_ports_config_info_t, audio_ports_config_info.Plugin);
    assert(std.mem.eql(u8, raw.CLAP_EXT_AUDIO_PORTS_CONFIG_INFO[0..], audio_ports_config_info.id));
    assert(std.mem.eql(u8, raw.CLAP_EXT_AUDIO_PORTS_CONFIG_INFO_COMPAT[0..], audio_ports_config_info.id_compat));
}
