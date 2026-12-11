const abi = @import("abi.zig");
const event = @import("clap_zig").event;
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(raw.clap_event_header_t, event.Header);
    abi.assertCompatible(raw.clap_event_note_t, event.Note);
    abi.assertCompatible(raw.clap_event_note_expression_t, event.NoteExpression);
    abi.assertCompatible(raw.clap_event_param_value_t, event.ParamValue);
    abi.assertCompatible(raw.clap_event_param_mod_t, event.ParamMod);
    abi.assertCompatible(raw.clap_event_param_gesture_t, event.ParamGesture);
    abi.assertCompatible(raw.clap_event_transport_t, event.Transport);
    abi.assertCompatible(raw.clap_event_midi_t, event.Midi);
    abi.assertCompatible(raw.clap_event_midi_sysex_t, event.MidiSysex);
    abi.assertCompatible(raw.clap_event_midi2_t, event.Midi2);
    abi.assertCompatible(raw.clap_input_events_t, event.InputEvents);
    abi.assertCompatible(raw.clap_output_events_t, event.OutputEvents);
    assert(raw.CLAP_CORE_EVENT_SPACE_ID == event.core.space_id);

    const Type = event.core.Type;
    assert(raw.CLAP_EVENT_NOTE_ON == @backingInt(Type.note_on));
    assert(raw.CLAP_EVENT_NOTE_OFF == @backingInt(Type.note_off));
    assert(raw.CLAP_EVENT_NOTE_CHOKE == @backingInt(Type.note_choke));
    assert(raw.CLAP_EVENT_NOTE_END == @backingInt(Type.note_end));
    assert(raw.CLAP_EVENT_NOTE_EXPRESSION == @backingInt(Type.note_expression));
    assert(raw.CLAP_EVENT_PARAM_VALUE == @backingInt(Type.param_value));
    assert(raw.CLAP_EVENT_PARAM_MOD == @backingInt(Type.param_mod));
    assert(raw.CLAP_EVENT_PARAM_GESTURE_BEGIN == @backingInt(Type.param_gesture_begin));
    assert(raw.CLAP_EVENT_PARAM_GESTURE_END == @backingInt(Type.param_gesture_end));
    assert(raw.CLAP_EVENT_TRANSPORT == @backingInt(Type.transport));
    assert(raw.CLAP_EVENT_MIDI == @backingInt(Type.midi));
    assert(raw.CLAP_EVENT_MIDI_SYSEX == @backingInt(Type.midi_sysex));
    assert(raw.CLAP_EVENT_MIDI2 == @backingInt(Type.midi2));

    const Id = event.NoteExpression.Id;
    assert(raw.CLAP_NOTE_EXPRESSION_VOLUME == @backingInt(Id.volume));
    assert(raw.CLAP_NOTE_EXPRESSION_PAN == @backingInt(Id.pan));
    assert(raw.CLAP_NOTE_EXPRESSION_TUNING == @backingInt(Id.tuning));
    assert(raw.CLAP_NOTE_EXPRESSION_VIBRATO == @backingInt(Id.vibrato));
    assert(raw.CLAP_NOTE_EXPRESSION_EXPRESSION == @backingInt(Id.expression));
    assert(raw.CLAP_NOTE_EXPRESSION_BRIGHTNESS == @backingInt(Id.brightness));
    assert(raw.CLAP_NOTE_EXPRESSION_PRESSURE == @backingInt(Id.pressure));

    const Flags = event.Header.Flags;
    assert(raw.CLAP_EVENT_IS_LIVE == @backingInt(Flags{ .is_live = true }));
    assert(raw.CLAP_EVENT_DONT_RECORD == @backingInt(Flags{ .dont_record = true }));
}

comptime {
    const Flags = event.Transport.Flags;
    assert(raw.CLAP_TRANSPORT_HAS_TEMPO == @backingInt(Flags{ .has_tempo = true }));
    assert(raw.CLAP_TRANSPORT_HAS_BEATS_TIMELINE == @backingInt(Flags{ .has_beats_timeline = true }));
    assert(raw.CLAP_TRANSPORT_HAS_SECONDS_TIMELINE == @backingInt(Flags{ .has_seconds_timeline = true }));
    assert(raw.CLAP_TRANSPORT_HAS_TIME_SIGNATURE == @backingInt(Flags{ .has_time_signature = true }));
    assert(raw.CLAP_TRANSPORT_IS_PLAYING == @backingInt(Flags{ .is_playing = true }));
    assert(raw.CLAP_TRANSPORT_IS_RECORDING == @backingInt(Flags{ .is_recording = true }));
    assert(raw.CLAP_TRANSPORT_IS_LOOP_ACTIVE == @backingInt(Flags{ .is_loop_active = true }));
    assert(raw.CLAP_TRANSPORT_IS_WITHIN_PRE_ROLL == @backingInt(Flags{ .is_within_pre_roll = true }));
}
