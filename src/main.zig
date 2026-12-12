const std = @import("std");
const Io = std.Io;

const Error = error{
    MissingDay,
    InvalidDay,
};

pub fn main(init: std.process.Init) !void {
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
        1 => std.debug.print("Day 1!\n", .{}),
        else => return Error.InvalidDay,
    }
}
