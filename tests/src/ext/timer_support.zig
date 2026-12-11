const abi = @import("../abi.zig");
const timer_support = @import("clap_zig").ext.timer_support;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_timer_support_t, timer_support.Plugin);
    abi.assertCompatible(c.clap_host_timer_support_t, timer_support.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_TIMER_SUPPORT[0..], timer_support.id));
}
