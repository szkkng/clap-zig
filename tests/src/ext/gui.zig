const abi = @import("../abi.zig");
const gui = @import("clap_zig").ext.gui;
const raw = @import("raw");

comptime {
    abi.assertCompatible(raw.clap_window_t, gui.Window);
    abi.assertCompatible(raw.clap_gui_resize_hints_t, gui.ResizeHints);
    abi.assertCompatible(raw.clap_plugin_gui_t, gui.Plugin);
    abi.assertCompatible(raw.clap_host_gui_t, gui.Host);
    abi.assertEqualCString(&raw.CLAP_EXT_GUI, gui.id);

    const window_api = gui.window_api;
    abi.assertEqualCString(&raw.CLAP_WINDOW_API_WIN32, window_api.win32);
    abi.assertEqualCString(&raw.CLAP_WINDOW_API_COCOA, window_api.cocoa);
    abi.assertEqualCString(&raw.CLAP_WINDOW_API_UIKIT, window_api.uikit);
    abi.assertEqualCString(&raw.CLAP_WINDOW_API_X11, window_api.x11);
    abi.assertEqualCString(&raw.CLAP_WINDOW_API_WAYLAND, window_api.wayland);
}
