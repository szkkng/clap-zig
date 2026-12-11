const abi = @import("../abi.zig");
const remote_controls = @import("clap_zig").ext.remote_controls;
const raw = @import("raw");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(raw.clap_remote_controls_page_t, remote_controls.Page);
    abi.assertCompatible(raw.clap_plugin_remote_controls_t, remote_controls.Plugin);
    abi.assertCompatible(raw.clap_host_remote_controls_t, remote_controls.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_REMOTE_CONTROLS, remote_controls.id);
    abi.assertEqualCString(&raw.CLAP_EXT_REMOTE_CONTROLS_COMPAT, remote_controls.id_compat);
    assert(raw.CLAP_REMOTE_CONTROLS_COUNT == remote_controls.controls_per_page);
}
