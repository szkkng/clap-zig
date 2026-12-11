const clap = @import("clap_zig");
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    assert(clap.BeatTime == raw.clap_beattime);
    assert(clap.SecTime == raw.clap_sectime);
    assert(raw.CLAP_BEATTIME_FACTOR == clap.beat_time_factor);
    assert(raw.CLAP_SECTIME_FACTOR == clap.sec_time_factor);
}
