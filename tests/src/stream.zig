const abi = @import("abi.zig");
const clap = @import("clap_zig");
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_istream_t, clap.IStream);
    abi.assertCompatible(c.clap_ostream_t, clap.OStream);
}
