const abi = @import("../abi.zig");
const ambisonic = @import("clap_zig").ext.ambisonic;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_ambisonic_config_t, ambisonic.Config);
    abi.assertCompatible(c.clap_plugin_ambisonic_t, ambisonic.Plugin);
    abi.assertCompatible(c.clap_host_ambisonic_t, ambisonic.Host);
    assert(std.mem.eql(u8, c.CLAP_EXT_AMBISONIC[0..], ambisonic.id));
    assert(std.mem.eql(u8, c.CLAP_EXT_AMBISONIC_COMPAT[0..], ambisonic.id_compat));
    assert(std.mem.eql(u8, c.CLAP_PORT_AMBISONIC[0..], ambisonic.port_type.ambisonic));

    const Ordering = ambisonic.Ordering;
    assert(c.CLAP_AMBISONIC_ORDERING_FUMA == @backingInt(Ordering.fuma));
    assert(c.CLAP_AMBISONIC_ORDERING_ACN == @backingInt(Ordering.acn));

    const Normalization = ambisonic.Normalization;
    assert(c.CLAP_AMBISONIC_NORMALIZATION_MAXN == @backingInt(Normalization.maxn));
    assert(c.CLAP_AMBISONIC_NORMALIZATION_SN3D == @backingInt(Normalization.sn3d));
    assert(c.CLAP_AMBISONIC_NORMALIZATION_N3D == @backingInt(Normalization.n3d));
    assert(c.CLAP_AMBISONIC_NORMALIZATION_SN2D == @backingInt(Normalization.sn2d));
    assert(c.CLAP_AMBISONIC_NORMALIZATION_N2D == @backingInt(Normalization.n2d));
}
