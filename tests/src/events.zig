const abi = @import("abi.zig");
const event = @import("clap_zig").event;
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(c.clap_event_header_t, event.Header);
    abi.assertCompatible(c.clap_event_note_t, event.Note);
    abi.assertCompatible(c.clap_event_note_expression_t, event.NoteExpression);
    abi.assertCompatible(c.clap_event_param_value_t, event.ParamValue);
    abi.assertCompatible(c.clap_event_param_mod_t, event.ParamMod);
    abi.assertCompatible(c.clap_event_param_gesture_t, event.ParamGesture);
    abi.assertCompatible(c.clap_event_transport_t, event.Transport);
    abi.assertCompatible(c.clap_event_midi_t, event.Midi);
    abi.assertCompatible(c.clap_event_midi_sysex_t, event.MidiSysex);
    abi.assertCompatible(c.clap_event_midi2_t, event.Midi2);
    abi.assertCompatible(c.clap_input_events_t, event.InputEvents);
    abi.assertCompatible(c.clap_output_events_t, event.OutputEvents);
    assert(c.CLAP_CORE_EVENT_SPACE_ID == event.core.space_id);

    const Type = event.core.Type;
    assert(c.CLAP_EVENT_NOTE_ON == @backingInt(Type.note_on));
    assert(c.CLAP_EVENT_NOTE_OFF == @backingInt(Type.note_off));
    assert(c.CLAP_EVENT_NOTE_CHOKE == @backingInt(Type.note_choke));
    assert(c.CLAP_EVENT_NOTE_END == @backingInt(Type.note_end));
    assert(c.CLAP_EVENT_NOTE_EXPRESSION == @backingInt(Type.note_expression));
    assert(c.CLAP_EVENT_PARAM_VALUE == @backingInt(Type.param_value));
    assert(c.CLAP_EVENT_PARAM_MOD == @backingInt(Type.param_mod));
    assert(c.CLAP_EVENT_PARAM_GESTURE_BEGIN == @backingInt(Type.param_gesture_begin));
    assert(c.CLAP_EVENT_PARAM_GESTURE_END == @backingInt(Type.param_gesture_end));
    assert(c.CLAP_EVENT_TRANSPORT == @backingInt(Type.transport));
    assert(c.CLAP_EVENT_MIDI == @backingInt(Type.midi));
    assert(c.CLAP_EVENT_MIDI_SYSEX == @backingInt(Type.midi_sysex));
    assert(c.CLAP_EVENT_MIDI2 == @backingInt(Type.midi2));

    const Id = event.NoteExpression.Id;
    assert(c.CLAP_NOTE_EXPRESSION_VOLUME == @backingInt(Id.volume));
    assert(c.CLAP_NOTE_EXPRESSION_PAN == @backingInt(Id.pan));
    assert(c.CLAP_NOTE_EXPRESSION_TUNING == @backingInt(Id.tuning));
    assert(c.CLAP_NOTE_EXPRESSION_VIBRATO == @backingInt(Id.vibrato));
    assert(c.CLAP_NOTE_EXPRESSION_EXPRESSION == @backingInt(Id.expression));
    assert(c.CLAP_NOTE_EXPRESSION_BRIGHTNESS == @backingInt(Id.brightness));
    assert(c.CLAP_NOTE_EXPRESSION_PRESSURE == @backingInt(Id.pressure));

    const Flags = event.Header.Flags;
    assert(c.CLAP_EVENT_IS_LIVE == @backingInt(Flags{ .is_live = true }));
    assert(c.CLAP_EVENT_DONT_RECORD == @backingInt(Flags{ .dont_record = true }));
}

comptime {
    const Flags = event.Transport.Flags;
    assert(c.CLAP_TRANSPORT_HAS_TEMPO == @backingInt(Flags{ .has_tempo = true }));
    assert(c.CLAP_TRANSPORT_HAS_BEATS_TIMELINE == @backingInt(Flags{ .has_beats_timeline = true }));
    assert(c.CLAP_TRANSPORT_HAS_SECONDS_TIMELINE == @backingInt(Flags{ .has_seconds_timeline = true }));
    assert(c.CLAP_TRANSPORT_HAS_TIME_SIGNATURE == @backingInt(Flags{ .has_time_signature = true }));
    assert(c.CLAP_TRANSPORT_IS_PLAYING == @backingInt(Flags{ .is_playing = true }));
    assert(c.CLAP_TRANSPORT_IS_RECORDING == @backingInt(Flags{ .is_recording = true }));
    assert(c.CLAP_TRANSPORT_IS_LOOP_ACTIVE == @backingInt(Flags{ .is_loop_active = true }));
    assert(c.CLAP_TRANSPORT_IS_WITHIN_PRE_ROLL == @backingInt(Flags{ .is_within_pre_roll = true }));
}
