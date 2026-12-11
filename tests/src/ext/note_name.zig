const abi = @import("../abi.zig");
const note_name = @import("clap_zig").ext.note_name;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_note_name_t, note_name.NoteName);
    abi.assertCompatible(raw.clap_plugin_note_name_t, note_name.Plugin);
    abi.assertCompatible(raw.clap_host_note_name_t, note_name.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_NOTE_NAME[0..], note_name.id));
}
