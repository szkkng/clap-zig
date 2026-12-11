const clap = @import("clap_zig");
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    assert(clap.BeatTime == c.clap_beattime);
    assert(clap.SecTime == c.clap_sectime);
    assert(c.CLAP_BEATTIME_FACTOR == clap.beat_time_factor);
    assert(c.CLAP_SECTIME_FACTOR == clap.sec_time_factor);
}
