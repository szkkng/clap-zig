const abi = @import("../abi.zig");
const audio_ports_activation = @import("clap_zig").ext.audio_ports_activation;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_audio_ports_activation_t, audio_ports_activation.Plugin);
    assert(std.mem.eql(u8, c.CLAP_EXT_AUDIO_PORTS_ACTIVATION[0..], audio_ports_activation.id));
    assert(std.mem.eql(u8, c.CLAP_EXT_AUDIO_PORTS_ACTIVATION_COMPAT[0..], audio_ports_activation.id_compat));
}
