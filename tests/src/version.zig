const abi = @import("abi.zig");
const Version = @import("clap_zig").Version;
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(c.clap_version_t, Version);
    assert(c.CLAP_VERSION_MAJOR == Version.current.major);
    assert(c.CLAP_VERSION_MINOR == Version.current.minor);
    assert(c.CLAP_VERSION_REVISION == Version.current.revision);
    const versions = [_]Version{
        .{ .major = 0, .minor = 99, .revision = 99 },
        .{ .major = 1, .minor = 0, .revision = 0 },
        .{ .major = 2, .minor = 0, .revision = 0 },
    };

    for (versions) |version| {
        assert(c.clap_version_is_compatible(.{
            .major = version.major,
            .minor = version.minor,
            .revision = version.revision,
        }) == version.isCompatible());
    }
}
