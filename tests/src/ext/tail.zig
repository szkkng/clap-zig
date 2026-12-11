const abi = @import("../abi.zig");
const tail = @import("clap_zig").ext.tail;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_plugin_tail_t, tail.Plugin);
    abi.assertCompatible(raw.clap_host_tail_t, tail.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_TAIL, tail.id);
}
