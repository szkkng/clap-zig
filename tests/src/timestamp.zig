const clap = @import("clap_zig");
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    assert(clap.Timestamp == c.clap_timestamp);
    assert(c.CLAP_TIMESTAMP_UNKNOWN == clap.timestamp_unknown);
}
