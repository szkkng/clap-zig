const abi = @import("../abi.zig");
const track_info = @import("clap_zig").ext.track_info;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_track_info_t, track_info.Info);
    abi.assertCompatible(raw.clap_plugin_track_info_t, track_info.Plugin);
    abi.assertCompatible(raw.clap_host_track_info_t, track_info.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_TRACK_INFO[0..], track_info.id));
    assert(std.mem.eql(u8, raw.CLAP_EXT_TRACK_INFO_COMPAT[0..], track_info.id_compat));

    const Flags = track_info.Info.Flags;
    assert(raw.CLAP_TRACK_INFO_HAS_TRACK_NAME == @backingInt(Flags{ .has_track_name = true }));
    assert(raw.CLAP_TRACK_INFO_HAS_TRACK_COLOR == @backingInt(Flags{ .has_track_color = true }));
    assert(raw.CLAP_TRACK_INFO_HAS_AUDIO_CHANNEL == @backingInt(Flags{ .has_audio_channel = true }));
    assert(raw.CLAP_TRACK_INFO_IS_FOR_RETURN_TRACK == @backingInt(Flags{ .is_for_return_track = true }));
    assert(raw.CLAP_TRACK_INFO_IS_FOR_BUS == @backingInt(Flags{ .is_for_bus = true }));
    assert(raw.CLAP_TRACK_INFO_IS_FOR_MASTER == @backingInt(Flags{ .is_for_master = true }));
}
