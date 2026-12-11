const abi = @import("../abi.zig");
const voice_info = @import("clap_zig").ext.voice_info;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_voice_info_t, voice_info.Info);
    abi.assertCompatible(c.clap_plugin_voice_info_t, voice_info.Plugin);
    abi.assertCompatible(c.clap_host_voice_info_t, voice_info.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_VOICE_INFO[0..], voice_info.id));
    assert(c.CLAP_VOICE_INFO_SUPPORTS_OVERLAPPING_NOTES == @backingInt(voice_info.Info.Flags{ .supports_overlapping_notes = true }));
}
