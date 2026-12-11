const abi = @import("../abi.zig");
const tail = @import("clap_zig").ext.tail;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_tail_t, tail.Plugin);
    abi.assertCompatible(raw.clap_host_tail_t, tail.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_TAIL[0..], tail.id));
}
