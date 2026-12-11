const abi = @import("../abi.zig");
const thread_check = @import("clap_zig").ext.thread_check;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_host_thread_check_t, thread_check.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_THREAD_CHECK, thread_check.id);
}
