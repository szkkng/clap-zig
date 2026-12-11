const abi = @import("../abi.zig");
const plugin = @import("clap_zig").factory.plugin;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_factory_t, plugin.Factory);
    assert(std.mem.eql(u8, raw.CLAP_PLUGIN_FACTORY_ID[0..], plugin.id));
}
