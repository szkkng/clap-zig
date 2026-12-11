const abi = @import("../abi.zig");
const timer_support = @import("clap_zig").ext.timer_support;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_timer_support_t, timer_support.Plugin);
    abi.assertCompatible(c.clap_host_timer_support_t, timer_support.Host);
    abi.assertEqualCString(&c.CLAP_EXT_TIMER_SUPPORT, timer_support.id);
}
