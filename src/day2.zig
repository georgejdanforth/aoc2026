const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;

const common = @import("common.zig");

pub fn run(io: Io, alloc: Allocator) !void {
    const program = try common.readFile(io, alloc, "inputs/day2");

    // Part 1
    {
        var pos: usize = 0;
        for (program) |next_color| {
            if (next_color == '\n') break;
            const pos_mod_6 = @mod(pos, 6);
            const next_color_pos = colorPos(next_color);
            if (pos_mod_6 < next_color_pos) {
                pos += next_color_pos - pos_mod_6;
            } else {
                pos += 6 - (pos_mod_6 - next_color_pos);
            }
        }

        std.debug.print("Part 1: {d}\n", .{pos});
    }
}

fn posColor(pos: usize) u8 {
    return "roygbv"[@mod(pos, 6)];
}

fn colorPos(color: u8) usize {
    return switch (color) {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        else => unreachable,
    };
}
