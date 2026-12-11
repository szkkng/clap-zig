const abi = @import("../abi.zig");
const note_name = @import("clap_zig").ext.note_name;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_note_name_t, note_name.NoteName);
    abi.assertCompatible(raw.clap_plugin_note_name_t, note_name.Plugin);
    abi.assertCompatible(raw.clap_host_note_name_t, note_name.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_NOTE_NAME, note_name.id);
}
