const abi = @import("../abi.zig");
const preset_discovery = @import("clap_zig").factory.preset_discovery;
const c = @import("clap_c");
const std = @import("std");
const assert = std.debug.assert;

comptime {
    abi.assertCompatible(c.clap_preset_discovery_metadata_receiver, preset_discovery.MetadataReceiver);
    abi.assertCompatible(c.clap_preset_discovery_filetype_t, preset_discovery.FileType);
    abi.assertCompatible(c.clap_preset_discovery_location_t, preset_discovery.Location);
    abi.assertCompatible(c.clap_preset_discovery_soundpack_t, preset_discovery.Soundpack);
    abi.assertCompatible(c.clap_preset_discovery_provider_t, preset_discovery.Provider);
    abi.assertCompatible(c.clap_preset_discovery_provider_descriptor_t, preset_discovery.Provider.Descriptor);
    abi.assertCompatible(c.clap_preset_discovery_indexer_t, preset_discovery.Indexer);
    abi.assertCompatible(c.clap_preset_discovery_factory, preset_discovery.Factory);
    assert(std.mem.eql(u8, c.CLAP_PRESET_DISCOVERY_FACTORY_ID[0..], preset_discovery.id));
    assert(std.mem.eql(u8, c.CLAP_PRESET_DISCOVERY_FACTORY_ID_COMPAT[0..], preset_discovery.id_compat));

    const Kind = preset_discovery.Location.Kind;
    assert(c.CLAP_PRESET_DISCOVERY_LOCATION_FILE == @backingInt(Kind.file));
    assert(c.CLAP_PRESET_DISCOVERY_LOCATION_PLUGIN == @backingInt(Kind.plugin));

    const Flags = preset_discovery.Flags;
    assert(c.CLAP_PRESET_DISCOVERY_IS_FACTORY_CONTENT == @backingInt(Flags{ .is_factory_content = true }));
    assert(c.CLAP_PRESET_DISCOVERY_IS_USER_CONTENT == @backingInt(Flags{ .is_user_content = true }));
    assert(c.CLAP_PRESET_DISCOVERY_IS_DEMO_CONTENT == @backingInt(Flags{ .is_demo_content = true }));
    assert(c.CLAP_PRESET_DISCOVERY_IS_FAVORITE == @backingInt(Flags{ .is_favorite = true }));
}
