const abi = @import("../abi.zig");
const params = @import("clap_zig").ext.params;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_param_info_t, params.Info);
    abi.assertCompatible(raw.clap_plugin_params_t, params.Plugin);
    abi.assertCompatible(raw.clap_host_params_t, params.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_PARAMS[0..], params.id));

    const Flags = params.Info.Flags;
    assert(raw.CLAP_PARAM_IS_STEPPED == @backingInt(Flags{ .is_stepped = true }));
    assert(raw.CLAP_PARAM_IS_PERIODIC == @backingInt(Flags{ .is_periodic = true }));
    assert(raw.CLAP_PARAM_IS_HIDDEN == @backingInt(Flags{ .is_hidden = true }));
    assert(raw.CLAP_PARAM_IS_READONLY == @backingInt(Flags{ .is_readonly = true }));
    assert(raw.CLAP_PARAM_IS_BYPASS == @backingInt(Flags{ .is_bypass = true }));
    assert(raw.CLAP_PARAM_IS_AUTOMATABLE == @backingInt(Flags{ .is_automatable = true }));
    assert(raw.CLAP_PARAM_IS_AUTOMATABLE_PER_NOTE_ID == @backingInt(Flags{ .is_automatable_per_note_id = true }));
    assert(raw.CLAP_PARAM_IS_AUTOMATABLE_PER_KEY == @backingInt(Flags{ .is_automatable_per_key = true }));
    assert(raw.CLAP_PARAM_IS_AUTOMATABLE_PER_CHANNEL == @backingInt(Flags{ .is_automatable_per_channel = true }));
    assert(raw.CLAP_PARAM_IS_AUTOMATABLE_PER_PORT == @backingInt(Flags{ .is_automatable_per_port = true }));
    assert(raw.CLAP_PARAM_IS_MODULATABLE == @backingInt(Flags{ .is_modulatable = true }));
    assert(raw.CLAP_PARAM_IS_MODULATABLE_PER_NOTE_ID == @backingInt(Flags{ .is_modulatable_per_note_id = true }));
    assert(raw.CLAP_PARAM_IS_MODULATABLE_PER_KEY == @backingInt(Flags{ .is_modulatable_per_key = true }));
    assert(raw.CLAP_PARAM_IS_MODULATABLE_PER_CHANNEL == @backingInt(Flags{ .is_modulatable_per_channel = true }));
    assert(raw.CLAP_PARAM_IS_MODULATABLE_PER_PORT == @backingInt(Flags{ .is_modulatable_per_port = true }));
    assert(raw.CLAP_PARAM_REQUIRES_PROCESS == @backingInt(Flags{ .requires_process = true }));
    assert(raw.CLAP_PARAM_IS_ENUM == @backingInt(Flags{ .is_enum = true }));

    const RescanFlags = params.Host.RescanFlags;
    assert(raw.CLAP_PARAM_RESCAN_VALUES == @backingInt(RescanFlags{ .values = true }));
    assert(raw.CLAP_PARAM_RESCAN_TEXT == @backingInt(RescanFlags{ .text = true }));
    assert(raw.CLAP_PARAM_RESCAN_INFO == @backingInt(RescanFlags{ .info = true }));
    assert(raw.CLAP_PARAM_RESCAN_ALL == @backingInt(RescanFlags{ .all = true }));

    const ClearFlags = params.Host.ClearFlags;
    assert(raw.CLAP_PARAM_CLEAR_ALL == @backingInt(ClearFlags{ .all = true }));
    assert(raw.CLAP_PARAM_CLEAR_AUTOMATIONS == @backingInt(ClearFlags{ .automations = true }));
    assert(raw.CLAP_PARAM_CLEAR_MODULATIONS == @backingInt(ClearFlags{ .modulations = true }));
}
