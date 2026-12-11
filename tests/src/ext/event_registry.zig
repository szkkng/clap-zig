const abi = @import("../abi.zig");
const event_registry = @import("clap_zig").ext.event_registry;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_host_event_registry_t, event_registry.Host);
    abi.assertEqualCString(&c.CLAP_EXT_EVENT_REGISTRY, event_registry.id);
}
