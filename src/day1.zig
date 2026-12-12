const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;

const common = @import("common.zig");

const FreqMap = std.AutoHashMap(u32, u32);

pub fn run(io: Io, alloc: Allocator) !void {
    // --- Begin commmon section

    const data = try common.readFile(io, alloc, "inputs/day1");

    var frequencies = FreqMap.init(alloc);
    var iter = common.StringIterator.init(data, .{});
    while (iter.next()) |line| {
        const id = try std.fmt.parseInt(u32, line, 10);

        const gop_result = try frequencies.getOrPut(id);
        if (gop_result.found_existing) {
            gop_result.value_ptr.* +%= 1;
        } else {
            gop_result.value_ptr.* = 1;
        }
    }
    var pairs: std.ArrayList(FreqMap.Entry) = .empty;
    var freq_iter = frequencies.iterator();
    while (freq_iter.next()) |entry| try pairs.append(alloc, entry);
    std.mem.sort(FreqMap.Entry, pairs.items, .{}, compareFreq);

    // --- End commmon section

    // Part 1
    {
        const highest_1 = pairs.items[0].key_ptr.*;
        const highest_2 = pairs.items[1].key_ptr.*;
        const highest_3 = pairs.items[2].key_ptr.*;
        const result = highest_1 * highest_2 * highest_3;
        std.debug.print("Part 1: {d} ({d}, {d}, {d})\n", .{ result, highest_1, highest_2, highest_3 });
    }

    // Part 2
    {
        const l = pairs.items.len;
        const lowest_1 = pairs.items[l - 1].key_ptr.*;
        const lowest_2 = pairs.items[l - 2].key_ptr.*;
        const lowest_3 = pairs.items[l - 3].key_ptr.*;
        const result = lowest_1 * lowest_2 * lowest_3;
        std.debug.print("Part 2: {d} ({d}, {d}, {d})\n", .{ result, lowest_1, lowest_2, lowest_3 });
    }
}

fn compareFreq(_: @TypeOf(.{}), a: FreqMap.Entry, b: FreqMap.Entry) bool {
    return a.value_ptr.* > b.value_ptr.*;
}
