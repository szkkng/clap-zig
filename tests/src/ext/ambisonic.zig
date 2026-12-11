const abi = @import("../abi.zig");
const ambisonic = @import("clap_zig").ext.ambisonic;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_ambisonic_config_t, ambisonic.Config);
    abi.assertCompatible(raw.clap_plugin_ambisonic_t, ambisonic.Plugin);
    abi.assertCompatible(raw.clap_host_ambisonic_t, ambisonic.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_AMBISONIC[0..], ambisonic.id));
    assert(std.mem.eql(u8, raw.CLAP_EXT_AMBISONIC_COMPAT[0..], ambisonic.id_compat));
    assert(std.mem.eql(u8, raw.CLAP_PORT_AMBISONIC[0..], ambisonic.port_type.ambisonic));

    const Ordering = ambisonic.Ordering;
    assert(raw.CLAP_AMBISONIC_ORDERING_FUMA == @backingInt(Ordering.fuma));
    assert(raw.CLAP_AMBISONIC_ORDERING_ACN == @backingInt(Ordering.acn));

    const Normalization = ambisonic.Normalization;
    assert(raw.CLAP_AMBISONIC_NORMALIZATION_MAXN == @backingInt(Normalization.maxn));
    assert(raw.CLAP_AMBISONIC_NORMALIZATION_SN3D == @backingInt(Normalization.sn3d));
    assert(raw.CLAP_AMBISONIC_NORMALIZATION_N3D == @backingInt(Normalization.n3d));
    assert(raw.CLAP_AMBISONIC_NORMALIZATION_SN2D == @backingInt(Normalization.sn2d));
    assert(raw.CLAP_AMBISONIC_NORMALIZATION_N2D == @backingInt(Normalization.n2d));
}
