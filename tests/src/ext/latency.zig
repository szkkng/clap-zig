const abi = @import("../abi.zig");
const latency = @import("clap_zig").ext.latency;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_latency_t, latency.Plugin);
    abi.assertCompatible(c.clap_host_latency_t, latency.Host);
    abi.assertEqualCString(&c.CLAP_EXT_LATENCY, latency.id);
}
