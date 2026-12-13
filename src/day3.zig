const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;

const common = @import("common.zig");

pub fn run(io: Io, alloc: Allocator) !void {
    const raw_grid = try common.readFile(io, alloc, "inputs/day3");
    var grid_al: std.ArrayList([]const u8) = .empty;
    var line_iter = common.StringIterator.init(raw_grid, .{});
    while (line_iter.next()) |line| {
        try grid_al.append(alloc, line);
    }

    const grid = Grid.init(grid_al.items);

    // Part 1
    {
        var num_squares: u64 = 0;
        const max_square_len = @min(grid.width, grid.height);
        for (0..grid.height) |i| {
            for (0..grid.width) |j| {
                if (grid.data[i][j] != '#') continue;
                for (1..max_square_len) |len| {
                    if (i + len >= grid.height or j + len >= grid.width) break;
                    if (grid.data[i][j + len] == '#' and grid.data[i + len][j] == '#' and grid.data[i + len][j + len] == '#') {
                        num_squares += 1;
                    }
                }
            }
        }

        std.debug.print("Part 1: {d}\n", .{num_squares});
    }
}

const Grid = struct {
    const Self = @This();

    data: [][]const u8,
    width: usize,
    height: usize,

    pub fn init(data: [][]const u8) Grid {
        return .{
            .data = data,
            .width = data[0].len,
            .height = data.len,
        };
    }
};
