const abi = @import("../abi.zig");
const gui = @import("clap_zig").ext.gui;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_window_t, gui.Window);
    abi.assertCompatible(raw.clap_gui_resize_hints_t, gui.ResizeHints);
    abi.assertCompatible(raw.clap_plugin_gui_t, gui.Plugin);
    abi.assertCompatible(raw.clap_host_gui_t, gui.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_GUI[0..], gui.id));

    const window_api = gui.window_api;
    assert(std.mem.eql(u8, raw.CLAP_WINDOW_API_WIN32[0..], window_api.win32));
    assert(std.mem.eql(u8, raw.CLAP_WINDOW_API_COCOA[0..], window_api.cocoa));
    assert(std.mem.eql(u8, raw.CLAP_WINDOW_API_UIKIT[0..], window_api.uikit));
    assert(std.mem.eql(u8, raw.CLAP_WINDOW_API_X11[0..], window_api.x11));
    assert(std.mem.eql(u8, raw.CLAP_WINDOW_API_WAYLAND[0..], window_api.wayland));
}
