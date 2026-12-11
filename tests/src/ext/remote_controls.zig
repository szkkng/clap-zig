const abi = @import("../abi.zig");
const remote_controls = @import("clap_zig").ext.remote_controls;
const c = @import("clap_c");
const assert = @import("std").debug.assert;

comptime {
    abi.assertCompatible(c.clap_remote_controls_page_t, remote_controls.Page);
    abi.assertCompatible(c.clap_plugin_remote_controls_t, remote_controls.Plugin);
    abi.assertCompatible(c.clap_host_remote_controls_t, remote_controls.Host);
    abi.assertEqualCString(&c.CLAP_EXT_REMOTE_CONTROLS, remote_controls.id);
    abi.assertEqualCString(&c.CLAP_EXT_REMOTE_CONTROLS_COMPAT, remote_controls.id_compat);
    assert(c.CLAP_REMOTE_CONTROLS_COUNT == remote_controls.controls_per_page);
}
