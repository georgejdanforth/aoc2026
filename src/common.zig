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

pub const StringIterator = struct {
    const Self = @This();

    const Options = struct {
        delimiter: u8 = '\n',
    };

    str: []const u8,
    pos: usize = 0,
    opts: Options,

    pub fn init(str: []const u8, opts: Options) Self {
        return .{
            .str = str,
            .opts = opts,
        };
    }

    pub fn next(self: *Self) ?[]const u8 {
        if (self.pos >= self.str.len) {
            return null;
        }

        const start = self.pos;
        var end = start + 1;
        while (end < self.str.len and self.str[end] != self.opts.delimiter) end +%= 1;

        self.pos = end + 1;

        return self.str[start..end];
    }
};
