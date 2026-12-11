const abi = @import("../abi.zig");
const audio_ports = @import("clap_zig").ext.audio_ports;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_audio_port_info_t, audio_ports.Info);
    abi.assertCompatible(raw.clap_plugin_audio_ports_t, audio_ports.Plugin);
    abi.assertCompatible(raw.clap_host_audio_ports_t, audio_ports.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_AUDIO_PORTS[0..], audio_ports.id));

    const port_type = audio_ports.port_type;
    assert(std.mem.eql(u8, raw.CLAP_PORT_MONO[0..], port_type.mono));
    assert(std.mem.eql(u8, raw.CLAP_PORT_STEREO[0..], port_type.stereo));

    const Flags = audio_ports.Info.Flags;
    assert(raw.CLAP_AUDIO_PORT_IS_MAIN == @backingInt(Flags{ .is_main = true }));
    assert(raw.CLAP_AUDIO_PORT_SUPPORTS_64BITS == @backingInt(Flags{ .supports_64bits = true }));
    assert(raw.CLAP_AUDIO_PORT_PREFERS_64BITS == @backingInt(Flags{ .prefers_64bits = true }));
    assert(raw.CLAP_AUDIO_PORT_REQUIRES_COMMON_SAMPLE_SIZE == @backingInt(Flags{ .requires_common_sample_size = true }));

    const RescanFlag = audio_ports.Host.RescanFlag;
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_NAMES == @backingInt(RescanFlag.names));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_FLAGS == @backingInt(RescanFlag.flags));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_CHANNEL_COUNT == @backingInt(RescanFlag.channel_count));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_PORT_TYPE == @backingInt(RescanFlag.port_type));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_IN_PLACE_PAIR == @backingInt(RescanFlag.in_place_pair));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_LIST == @backingInt(RescanFlag.list));

    const RescanFlags = audio_ports.Host.RescanFlags;
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_NAMES == @backingInt(RescanFlags{ .names = true }));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_FLAGS == @backingInt(RescanFlags{ .flags = true }));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_CHANNEL_COUNT == @backingInt(RescanFlags{ .channel_count = true }));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_PORT_TYPE == @backingInt(RescanFlags{ .port_type = true }));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_IN_PLACE_PAIR == @backingInt(RescanFlags{ .in_place_pair = true }));
    assert(raw.CLAP_AUDIO_PORTS_RESCAN_LIST == @backingInt(RescanFlags{ .list = true }));
}
