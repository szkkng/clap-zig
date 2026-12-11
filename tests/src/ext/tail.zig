const abi = @import("../abi.zig");
const tail = @import("clap_zig").ext.tail;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_tail_t, tail.Plugin);
    abi.assertCompatible(c.clap_host_tail_t, tail.Host);
    abi.assertEqualCString(&c.CLAP_EXT_TAIL, tail.id);
}
