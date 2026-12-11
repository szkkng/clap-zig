const abi = @import("../abi.zig");
const audio_ports_activation = @import("clap_zig").ext.audio_ports_activation;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_audio_ports_activation_t, audio_ports_activation.Plugin);
    assert(std.mem.eql(u8, raw.CLAP_EXT_AUDIO_PORTS_ACTIVATION[0..], audio_ports_activation.id));
    assert(std.mem.eql(u8, raw.CLAP_EXT_AUDIO_PORTS_ACTIVATION_COMPAT[0..], audio_ports_activation.id_compat));
}
