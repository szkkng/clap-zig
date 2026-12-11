const abi = @import("../abi.zig");
const thread_pool = @import("clap_zig").ext.thread_pool;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_thread_pool_t, thread_pool.Plugin);
    abi.assertCompatible(c.clap_host_thread_pool_t, thread_pool.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_THREAD_POOL[0..], thread_pool.id));
}
