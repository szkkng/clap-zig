const abi = @import("../abi.zig");
const thread_check = @import("clap_zig").ext.thread_check;
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_host_thread_check_t, thread_check.Host);
    abi.assertEqualCString(&c.CLAP_EXT_THREAD_CHECK, thread_check.id);
}
