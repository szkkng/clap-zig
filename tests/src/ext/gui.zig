const abi = @import("../abi.zig");
const gui = @import("clap_zig").ext.gui;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_window_t, gui.Window);
    abi.assertCompatible(c.clap_gui_resize_hints_t, gui.ResizeHints);
    abi.assertCompatible(c.clap_plugin_gui_t, gui.Plugin);
    abi.assertCompatible(c.clap_host_gui_t, gui.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_GUI[0..], gui.id));

    const window_api = gui.window_api;
    assert(std.mem.eql(u8, c.CLAP_WINDOW_API_WIN32[0..], window_api.win32));
    assert(std.mem.eql(u8, c.CLAP_WINDOW_API_COCOA[0..], window_api.cocoa));
    assert(std.mem.eql(u8, c.CLAP_WINDOW_API_UIKIT[0..], window_api.uikit));
    assert(std.mem.eql(u8, c.CLAP_WINDOW_API_X11[0..], window_api.x11));
    assert(std.mem.eql(u8, c.CLAP_WINDOW_API_WAYLAND[0..], window_api.wayland));
}
