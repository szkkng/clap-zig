const abi = @import("../abi.zig");
const event_registry = @import("clap_zig").ext.event_registry;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_host_event_registry_t, event_registry.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_EVENT_REGISTRY[0..], event_registry.id));
}
