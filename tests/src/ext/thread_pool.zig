const abi = @import("../abi.zig");
const thread_pool = @import("clap_zig").ext.thread_pool;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_plugin_thread_pool_t, thread_pool.Plugin);
    abi.assertCompatible(c.clap_host_thread_pool_t, thread_pool.Host);
    abi.assertEqualCString(&c.CLAP_EXT_THREAD_POOL, thread_pool.id);
}
