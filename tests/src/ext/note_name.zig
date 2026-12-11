const abi = @import("../abi.zig");
const note_name = @import("clap_zig").ext.note_name;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_note_name_t, note_name.NoteName);
    abi.assertCompatible(c.clap_plugin_note_name_t, note_name.Plugin);
    abi.assertCompatible(c.clap_host_note_name_t, note_name.Host);
    abi.assertEqualCString(&c.CLAP_EXT_NOTE_NAME, note_name.id);
}
