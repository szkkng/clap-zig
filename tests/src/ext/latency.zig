const abi = @import("../abi.zig");
const latency = @import("clap_zig").ext.latency;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_latency_t, latency.Plugin);
    abi.assertCompatible(raw.clap_host_latency_t, latency.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_LATENCY[0..], latency.id));
}
