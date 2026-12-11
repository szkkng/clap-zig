const abi = @import("abi.zig");
const clap = @import("clap_zig");
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(c.clap_process_t, clap.Process);

    const Status = clap.Process.Status;
    assert(c.CLAP_PROCESS_ERROR == @backingInt(Status.@"error"));
    assert(c.CLAP_PROCESS_CONTINUE == @backingInt(Status.@"continue"));
    assert(c.CLAP_PROCESS_CONTINUE_IF_NOT_QUIET == @backingInt(Status.continue_if_not_quiet));
    assert(c.CLAP_PROCESS_TAIL == @backingInt(Status.tail));
    assert(c.CLAP_PROCESS_SLEEP == @backingInt(Status.sleep));
}
