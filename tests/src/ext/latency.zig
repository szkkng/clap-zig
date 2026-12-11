const abi = @import("../abi.zig");
const latency = @import("clap_zig").ext.latency;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_plugin_latency_t, latency.Plugin);
    abi.assertCompatible(raw.clap_host_latency_t, latency.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_LATENCY, latency.id);
}
