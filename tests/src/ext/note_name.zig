const abi = @import("../abi.zig");
const note_name = @import("clap_zig").ext.note_name;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_note_name_t, note_name.NoteName);
    abi.assertCompatible(c.clap_plugin_note_name_t, note_name.Plugin);
    abi.assertCompatible(c.clap_host_note_name_t, note_name.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_NOTE_NAME[0..], note_name.id));
}
