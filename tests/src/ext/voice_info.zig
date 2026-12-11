const abi = @import("../abi.zig");
const voice_info = @import("clap_zig").ext.voice_info;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_voice_info_t, voice_info.Info);
    abi.assertCompatible(raw.clap_plugin_voice_info_t, voice_info.Plugin);
    abi.assertCompatible(raw.clap_host_voice_info_t, voice_info.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_VOICE_INFO[0..], voice_info.id));
    assert(raw.CLAP_VOICE_INFO_SUPPORTS_OVERLAPPING_NOTES == @backingInt(voice_info.Info.Flags{ .supports_overlapping_notes = true }));
}
