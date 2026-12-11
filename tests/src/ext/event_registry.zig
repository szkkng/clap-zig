const abi = @import("../abi.zig");
const event_registry = @import("clap_zig").ext.event_registry;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_host_event_registry_t, event_registry.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_EVENT_REGISTRY, event_registry.id);
}
