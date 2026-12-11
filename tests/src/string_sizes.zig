const clap = @import("clap_zig");
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    assert(c.CLAP_NAME_SIZE == clap.name_size);
    assert(c.CLAP_PATH_SIZE == clap.path_size);
}
