const clap = @import("clap_zig");
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    assert(clap.Timestamp == raw.clap_timestamp);
    assert(raw.CLAP_TIMESTAMP_UNKNOWN == clap.timestamp_unknown);
}
