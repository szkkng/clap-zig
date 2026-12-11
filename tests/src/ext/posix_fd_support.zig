const abi = @import("../abi.zig");
const posix_fd_support = @import("clap_zig").ext.posix_fd_support;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_posix_fd_support, posix_fd_support.Plugin);
    abi.assertCompatible(c.clap_host_posix_fd_support, posix_fd_support.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_POSIX_FD_SUPPORT[0..], posix_fd_support.id));

    const Flags = posix_fd_support.Flags;
    assert(c.CLAP_POSIX_FD_READ == @backingInt(Flags{ .read = true }));
    assert(c.CLAP_POSIX_FD_WRITE == @backingInt(Flags{ .write = true }));
    assert(c.CLAP_POSIX_FD_ERROR == @backingInt(Flags{ .@"error" = true }));
}
