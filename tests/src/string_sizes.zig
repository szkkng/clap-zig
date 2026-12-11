const clap = @import("clap_zig");
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    assert(raw.CLAP_NAME_SIZE == clap.name_size);
    assert(raw.CLAP_PATH_SIZE == clap.path_size);
}
