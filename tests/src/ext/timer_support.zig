const abi = @import("../abi.zig");
const timer_support = @import("clap_zig").ext.timer_support;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_plugin_timer_support_t, timer_support.Plugin);
    abi.assertCompatible(raw.clap_host_timer_support_t, timer_support.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_TIMER_SUPPORT, timer_support.id);
}
