const abi = @import("../abi.zig");
const thread_pool = @import("clap_zig").ext.thread_pool;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_plugin_thread_pool_t, thread_pool.Plugin);
    abi.assertCompatible(raw.clap_host_thread_pool_t, thread_pool.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_THREAD_POOL, thread_pool.id);
}
