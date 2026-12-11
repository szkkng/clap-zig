const clap = @import("clap_zig");
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    assert(clap.Id == c.clap_id);
    assert(c.CLAP_INVALID_ID == clap.invalid_id);
}
