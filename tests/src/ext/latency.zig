const abi = @import("../abi.zig");
const latency = @import("clap_zig").ext.latency;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_latency_t, latency.Plugin);
    abi.assertCompatible(c.clap_host_latency_t, latency.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_LATENCY[0..], latency.id));
}
