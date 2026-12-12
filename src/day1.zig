const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;

const common = @import("common.zig");

pub fn run(io: Io, alloc: Allocator) !void {
    const data = try common.readFile(io, alloc, "inputs/day1");
    std.debug.print("{s}", .{data});
}
