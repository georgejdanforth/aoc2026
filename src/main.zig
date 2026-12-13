const std = @import("std");
const Io = std.Io;

const day1 = @import("day1.zig");
const day2 = @import("day2.zig");
const day3 = @import("day3.zig");

const Error = error{
    MissingDay,
    InvalidDay,
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const alloc = init.arena.allocator();
    const args = try init.minimal.args.toSlice(alloc);
    if (args.len < 2) {
        return Error.MissingDay;
    }
    const day = std.fmt.parseInt(u32, args[1], 10) catch |err| {
        std.debug.print("Invalid day: {s}\n", .{args[1]});
        return err;
    };

    switch (day) {
        1 => try day1.run(io, alloc),
        2 => try day2.run(io, alloc),
        3 => try day3.run(io, alloc),
        else => return Error.InvalidDay,
    }
}
