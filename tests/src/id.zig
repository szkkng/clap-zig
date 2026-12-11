const clap = @import("clap_zig");
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    assert(clap.Id == raw.clap_id);
    assert(raw.CLAP_INVALID_ID == clap.invalid_id);
}
