const abi = @import("../abi.zig");
const preset_load = @import("clap_zig").ext.preset_load;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_preset_load_t, preset_load.Plugin);
    abi.assertCompatible(c.clap_host_preset_load_t, preset_load.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_PRESET_LOAD[0..], preset_load.id));
    assert(std.mem.eql(u8, c.CLAP_EXT_PRESET_LOAD_COMPAT[0..], preset_load.id_compat));
}
