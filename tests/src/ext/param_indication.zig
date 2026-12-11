const abi = @import("../abi.zig");
const param_indication = @import("clap_zig").ext.param_indication;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_plugin_param_indication_t, param_indication.Plugin);
    assert(std.mem.eql(u8, c.CLAP_EXT_PARAM_INDICATION[0..], param_indication.id));
    assert(std.mem.eql(u8, c.CLAP_EXT_PARAM_INDICATION_COMPAT[0..], param_indication.id_compat));

    const AutomationState = param_indication.AutomationState;
    assert(c.CLAP_PARAM_INDICATION_AUTOMATION_NONE == @backingInt(AutomationState.none));
    assert(c.CLAP_PARAM_INDICATION_AUTOMATION_PRESENT == @backingInt(AutomationState.present));
    assert(c.CLAP_PARAM_INDICATION_AUTOMATION_PLAYING == @backingInt(AutomationState.playing));
    assert(c.CLAP_PARAM_INDICATION_AUTOMATION_RECORDING == @backingInt(AutomationState.recording));
    assert(c.CLAP_PARAM_INDICATION_AUTOMATION_OVERRIDING == @backingInt(AutomationState.overriding));
}
