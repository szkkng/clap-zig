const abi = @import("../abi.zig");
const thread_check = @import("clap_zig").ext.thread_check;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_host_thread_check_t, thread_check.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_THREAD_CHECK[0..], thread_check.id));
}
