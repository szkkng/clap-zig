const abi = @import("abi.zig");
const clap = @import("clap_zig");
const c = @import("clap_c");

comptime {
    abi.assertCompatible(c.clap_audio_buffer_t, clap.AudioBuffer);
}
