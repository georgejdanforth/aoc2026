const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;

pub fn readFile(io: Io, alloc: Allocator, path: []const u8) ![]const u8 {
    var buf: [64]u8 = undefined;

    const file = try std.Io.Dir.cwd().openFile(io, path, .{});
    defer file.close(io);
    var reader = file.reader(io, &buf);
    const file_size = try reader.getSize();

    return try std.Io.Reader.readAllocAll(&reader.interface, alloc, file_size);
}
