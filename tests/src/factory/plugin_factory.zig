const abi = @import("../abi.zig");
const plugin = @import("clap_zig").factory.plugin;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_factory_t, plugin.Factory);
    assert(std.mem.eql(u8, c.CLAP_PLUGIN_FACTORY_ID[0..], plugin.id));
}
