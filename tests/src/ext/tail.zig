const abi = @import("../abi.zig");
const tail = @import("clap_zig").ext.tail;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_tail_t, tail.Plugin);
    abi.assertCompatible(c.clap_host_tail_t, tail.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_TAIL[0..], tail.id));
}
