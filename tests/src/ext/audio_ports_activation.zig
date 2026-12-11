const abi = @import("../abi.zig");
const audio_ports_activation = @import("clap_zig").ext.audio_ports_activation;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_plugin_audio_ports_activation_t, audio_ports_activation.Plugin);
    abi.assertEqualCString(&raw.CLAP_EXT_AUDIO_PORTS_ACTIVATION, audio_ports_activation.id);
    abi.assertEqualCString(&raw.CLAP_EXT_AUDIO_PORTS_ACTIVATION_COMPAT, audio_ports_activation.id_compat);
}
