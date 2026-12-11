const abi = @import("../abi.zig");
const configurable_audio_ports = @import("clap_zig").ext.configurable_audio_ports;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_audio_port_configuration_request, configurable_audio_ports.ConfigurationRequest);
    abi.assertCompatible(raw.clap_plugin_configurable_audio_ports_t, configurable_audio_ports.Plugin);
    assert(std.mem.eql(u8, raw.CLAP_EXT_CONFIGURABLE_AUDIO_PORTS[0..], configurable_audio_ports.id));
    assert(std.mem.eql(u8, raw.CLAP_EXT_CONFIGURABLE_AUDIO_PORTS_COMPAT[0..], configurable_audio_ports.id_compat));
}
