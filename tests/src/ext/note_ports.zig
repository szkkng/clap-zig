const abi = @import("../abi.zig");
const note_ports = @import("clap_zig").ext.note_ports;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_note_port_info_t, note_ports.Info);
    abi.assertCompatible(c.clap_plugin_note_ports_t, note_ports.Plugin);
    abi.assertCompatible(c.clap_host_note_ports_t, note_ports.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_NOTE_PORTS[0..], note_ports.id));

    const Dialects = note_ports.Dialects;
    assert(c.CLAP_NOTE_DIALECT_CLAP == @backingInt(Dialects{ .clap = true }));
    assert(c.CLAP_NOTE_DIALECT_MIDI == @backingInt(Dialects{ .midi = true }));
    assert(c.CLAP_NOTE_DIALECT_MIDI_MPE == @backingInt(Dialects{ .midi_mpe = true }));
    assert(c.CLAP_NOTE_DIALECT_MIDI2 == @backingInt(Dialects{ .midi2 = true }));

    const Dialect = note_ports.Dialect;
    assert(c.CLAP_NOTE_DIALECT_CLAP == @backingInt(Dialect.clap));
    assert(c.CLAP_NOTE_DIALECT_MIDI == @backingInt(Dialect.midi));
    assert(c.CLAP_NOTE_DIALECT_MIDI_MPE == @backingInt(Dialect.midi_mpe));
    assert(c.CLAP_NOTE_DIALECT_MIDI2 == @backingInt(Dialect.midi2));

    const RescanFlags = note_ports.Host.RescanFlags;
    assert(c.CLAP_NOTE_PORTS_RESCAN_ALL == @backingInt(RescanFlags{ .all = true }));
    assert(c.CLAP_NOTE_PORTS_RESCAN_NAMES == @backingInt(RescanFlags{ .names = true }));
}
