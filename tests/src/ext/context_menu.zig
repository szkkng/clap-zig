const abi = @import("../abi.zig");
const context_menu = @import("clap_zig").ext.context_menu;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_context_menu_target_t, context_menu.Target);
    abi.assertCompatible(raw.clap_context_menu_entry_t, context_menu.Entry);
    abi.assertCompatible(raw.clap_context_menu_check_entry_t, context_menu.CheckEntry);
    abi.assertCompatible(raw.clap_context_menu_item_title_t, context_menu.ItemTitle);
    abi.assertCompatible(raw.clap_context_menu_submenu_t, context_menu.Submenu);
    abi.assertCompatible(raw.clap_context_menu_builder_t, context_menu.Builder);
    abi.assertCompatible(raw.clap_plugin_context_menu_t, context_menu.Plugin);
    abi.assertCompatible(raw.clap_host_context_menu_t, context_menu.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_CONTEXT_MENU[0..], context_menu.id));
    assert(std.mem.eql(u8, raw.CLAP_EXT_CONTEXT_MENU_COMPAT[0..], context_menu.id_compat));

    const TargetKind = context_menu.Target.Kind;
    assert(raw.CLAP_CONTEXT_MENU_TARGET_KIND_GLOBAL == @backingInt(TargetKind.global));
    assert(raw.CLAP_CONTEXT_MENU_TARGET_KIND_PARAM == @backingInt(TargetKind.param));

    const ItemKind = context_menu.ItemKind;
    assert(raw.CLAP_CONTEXT_MENU_ITEM_ENTRY == @backingInt(ItemKind.entry));
    assert(raw.CLAP_CONTEXT_MENU_ITEM_CHECK_ENTRY == @backingInt(ItemKind.check_entry));
    assert(raw.CLAP_CONTEXT_MENU_ITEM_SEPARATOR == @backingInt(ItemKind.separator));
    assert(raw.CLAP_CONTEXT_MENU_ITEM_BEGIN_SUBMENU == @backingInt(ItemKind.begin_submenu));
    assert(raw.CLAP_CONTEXT_MENU_ITEM_END_SUBMENU == @backingInt(ItemKind.end_submenu));
    assert(raw.CLAP_CONTEXT_MENU_ITEM_TITLE == @backingInt(ItemKind.title));
}
