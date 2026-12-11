const abi = @import("abi.zig");
const clap = @import("clap_zig");
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(raw.clap_process_t, clap.Process);

    const Status = clap.Process.Status;
    assert(raw.CLAP_PROCESS_ERROR == @backingInt(Status.@"error"));
    assert(raw.CLAP_PROCESS_CONTINUE == @backingInt(Status.@"continue"));
    assert(raw.CLAP_PROCESS_CONTINUE_IF_NOT_QUIET == @backingInt(Status.continue_if_not_quiet));
    assert(raw.CLAP_PROCESS_TAIL == @backingInt(Status.tail));
    assert(raw.CLAP_PROCESS_SLEEP == @backingInt(Status.sleep));
}
