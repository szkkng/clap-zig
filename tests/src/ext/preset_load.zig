const abi = @import("../abi.zig");
const preset_load = @import("clap_zig").ext.preset_load;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_preset_load_t, preset_load.Plugin);
    abi.assertCompatible(raw.clap_host_preset_load_t, preset_load.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_PRESET_LOAD[0..], preset_load.id));
    assert(std.mem.eql(u8, raw.CLAP_EXT_PRESET_LOAD_COMPAT[0..], preset_load.id_compat));
}
