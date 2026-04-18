const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const linkage = b.option(std.builtin.LinkMode, "linkage", "Linkage type for the library") orelse .static;

    const libart_dep = b.dependency("libart", .{});

    const lib = b.addLibrary(.{
        .name = "art",
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
        .linkage = linkage,
    });
    lib.root_module.addIncludePath(libart_dep.path("src"));
    lib.root_module.addCSourceFile(.{ .file = libart_dep.path("src/art.c") });
    lib.installHeader(libart_dep.path("src/art.h"), "art.h");

    b.installArtifact(lib);
}
