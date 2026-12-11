const abi = @import("../abi.zig");
const audio_ports_activation = @import("clap_zig").ext.audio_ports_activation;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_audio_ports_activation_t, audio_ports_activation.Plugin);
    abi.assertEqualCString(&c.CLAP_EXT_AUDIO_PORTS_ACTIVATION, audio_ports_activation.id);
    abi.assertEqualCString(&c.CLAP_EXT_AUDIO_PORTS_ACTIVATION_COMPAT, audio_ports_activation.id_compat);
}
