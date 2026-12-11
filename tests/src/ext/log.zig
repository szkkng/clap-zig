const abi = @import("../abi.zig");
const log = @import("clap_zig").ext.log;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_host_log_t, log.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_LOG[0..], log.id));

    const Severity = log.Severity;
    assert(raw.CLAP_LOG_DEBUG == @backingInt(Severity.debug));
    assert(raw.CLAP_LOG_INFO == @backingInt(Severity.info));
    assert(raw.CLAP_LOG_WARNING == @backingInt(Severity.warning));
    assert(raw.CLAP_LOG_ERROR == @backingInt(Severity.@"error"));
    assert(raw.CLAP_LOG_FATAL == @backingInt(Severity.fatal));
    assert(raw.CLAP_LOG_HOST_MISBEHAVING == @backingInt(Severity.host_misbehaving));
    assert(raw.CLAP_LOG_PLUGIN_MISBEHAVING == @backingInt(Severity.plugin_misbehaving));
}
