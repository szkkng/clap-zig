const abi = @import("../abi.zig");
const surround = @import("clap_zig").ext.surround;
const raw = @import("raw");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(raw.clap_plugin_surround_t, surround.Plugin);
    abi.assertCompatible(raw.clap_host_surround_t, surround.Host);
    assert(std.mem.eql(u8, raw.CLAP_EXT_SURROUND[0..], surround.id));
    assert(std.mem.eql(u8, raw.CLAP_EXT_SURROUND_COMPAT[0..], surround.id_compat));
    assert(std.mem.eql(u8, raw.CLAP_PORT_SURROUND[0..], surround.port_type.surround));

    const Channel = surround.Channel;
    assert(raw.CLAP_SURROUND_FL == @backingInt(Channel.fl));
    assert(raw.CLAP_SURROUND_FR == @backingInt(Channel.fr));
    assert(raw.CLAP_SURROUND_FC == @backingInt(Channel.fc));
    assert(raw.CLAP_SURROUND_LFE == @backingInt(Channel.lfe));
    assert(raw.CLAP_SURROUND_BL == @backingInt(Channel.bl));
    assert(raw.CLAP_SURROUND_BR == @backingInt(Channel.br));
    assert(raw.CLAP_SURROUND_FLC == @backingInt(Channel.flc));
    assert(raw.CLAP_SURROUND_FRC == @backingInt(Channel.frc));
    assert(raw.CLAP_SURROUND_BC == @backingInt(Channel.bc));
    assert(raw.CLAP_SURROUND_SL == @backingInt(Channel.sl));
    assert(raw.CLAP_SURROUND_SR == @backingInt(Channel.sr));
    assert(raw.CLAP_SURROUND_TC == @backingInt(Channel.tc));
    assert(raw.CLAP_SURROUND_TFL == @backingInt(Channel.tfl));
    assert(raw.CLAP_SURROUND_TFC == @backingInt(Channel.tfc));
    assert(raw.CLAP_SURROUND_TFR == @backingInt(Channel.tfr));
    assert(raw.CLAP_SURROUND_TBL == @backingInt(Channel.tbl));
    assert(raw.CLAP_SURROUND_TBC == @backingInt(Channel.tbc));
    assert(raw.CLAP_SURROUND_TBR == @backingInt(Channel.tbr));
    assert(raw.CLAP_SURROUND_TSL == @backingInt(Channel.tsl));
    assert(raw.CLAP_SURROUND_TSR == @backingInt(Channel.tsr));

    const ChannelMask = surround.ChannelMask;
    assert(@backingInt(ChannelMask{ .fl = true }) == @as(u64, 1) << @backingInt(Channel.fl));
    assert(@backingInt(ChannelMask{ .fr = true }) == @as(u64, 1) << @backingInt(Channel.fr));
    assert(@backingInt(ChannelMask{ .fc = true }) == @as(u64, 1) << @backingInt(Channel.fc));
    assert(@backingInt(ChannelMask{ .lfe = true }) == @as(u64, 1) << @backingInt(Channel.lfe));
    assert(@backingInt(ChannelMask{ .bl = true }) == @as(u64, 1) << @backingInt(Channel.bl));
    assert(@backingInt(ChannelMask{ .br = true }) == @as(u64, 1) << @backingInt(Channel.br));
    assert(@backingInt(ChannelMask{ .flc = true }) == @as(u64, 1) << @backingInt(Channel.flc));
    assert(@backingInt(ChannelMask{ .frc = true }) == @as(u64, 1) << @backingInt(Channel.frc));
    assert(@backingInt(ChannelMask{ .bc = true }) == @as(u64, 1) << @backingInt(Channel.bc));
    assert(@backingInt(ChannelMask{ .sl = true }) == @as(u64, 1) << @backingInt(Channel.sl));
    assert(@backingInt(ChannelMask{ .sr = true }) == @as(u64, 1) << @backingInt(Channel.sr));
    assert(@backingInt(ChannelMask{ .tc = true }) == @as(u64, 1) << @backingInt(Channel.tc));
    assert(@backingInt(ChannelMask{ .tfl = true }) == @as(u64, 1) << @backingInt(Channel.tfl));
    assert(@backingInt(ChannelMask{ .tfc = true }) == @as(u64, 1) << @backingInt(Channel.tfc));
    assert(@backingInt(ChannelMask{ .tfr = true }) == @as(u64, 1) << @backingInt(Channel.tfr));
    assert(@backingInt(ChannelMask{ .tbl = true }) == @as(u64, 1) << @backingInt(Channel.tbl));
    assert(@backingInt(ChannelMask{ .tbc = true }) == @as(u64, 1) << @backingInt(Channel.tbc));
    assert(@backingInt(ChannelMask{ .tbr = true }) == @as(u64, 1) << @backingInt(Channel.tbr));
    assert(@backingInt(ChannelMask{ .tsl = true }) == @as(u64, 1) << @backingInt(Channel.tsl));
    assert(@backingInt(ChannelMask{ .tsr = true }) == @as(u64, 1) << @backingInt(Channel.tsr));
}
