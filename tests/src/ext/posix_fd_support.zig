const abi = @import("../abi.zig");
const posix_fd_support = @import("clap_zig").ext.posix_fd_support;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_posix_fd_support, posix_fd_support.Plugin);
    abi.assertCompatible(raw.clap_host_posix_fd_support, posix_fd_support.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_POSIX_FD_SUPPORT[0..], posix_fd_support.id));

    const Flags = posix_fd_support.Flags;
    assert(raw.CLAP_POSIX_FD_READ == @backingInt(Flags{ .read = true }));
    assert(raw.CLAP_POSIX_FD_WRITE == @backingInt(Flags{ .write = true }));
    assert(raw.CLAP_POSIX_FD_ERROR == @backingInt(Flags{ .@"error" = true }));
}
