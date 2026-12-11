const abi = @import("../abi.zig");
const configurable_audio_ports = @import("clap_zig").ext.configurable_audio_ports;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_audio_port_configuration_request, configurable_audio_ports.ConfigurationRequest);
    abi.assertCompatible(c.clap_plugin_configurable_audio_ports_t, configurable_audio_ports.Plugin);
    abi.assertEqualCString(&c.CLAP_EXT_CONFIGURABLE_AUDIO_PORTS, configurable_audio_ports.id);
    abi.assertEqualCString(&c.CLAP_EXT_CONFIGURABLE_AUDIO_PORTS_COMPAT, configurable_audio_ports.id_compat);
}
