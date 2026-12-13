const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;

const common = @import("common.zig");

pub fn run(io: Io, alloc: Allocator) !void {
    const program = try common.readFile(io, alloc, "inputs/day2");

    // Part 1
    {
        const result = executeProgram(program);
        std.debug.print("Part 1: {d}\n", .{result});
    }

    // Part 2
    {
        var new_program: std.ArrayList(u8) = .empty;
        var counter = InstructionCounter.init(program);
        var pos: usize = 0;

        while (!counter.isEmpty()) {
            var dist: usize = 6;
            var instr = Instruction.fromPos(@mod(pos, 6));
            while (!counter.pop(instr)) {
                instr = instr.prev();
                dist -= 1;
            }

            pos += dist;
            try new_program.append(alloc, @backingInt(instr));
        }

        const result = executeProgram(new_program.items);
        std.debug.print("Part 2: {d}\n", .{result});
    }
}

fn executeProgram(program: []const u8) usize {
    var pos: usize = 0;
    for (program) |next_instr_char| {
        if (next_instr_char == '\n') break;

        const next_instr: Instruction = @fromBackingInt(next_instr_char);
        const next_color_pos = next_instr.pos();
        const pos_mod_6 = @mod(pos, 6);

        if (pos_mod_6 < next_color_pos) {
            pos += next_color_pos - pos_mod_6;
        } else {
            pos += 6 - (pos_mod_6 - next_color_pos);
        }
    }
    return pos;
}

const Instruction = enum(u8) {
    r = 'r',
    o = 'o',
    y = 'y',
    g = 'g',
    b = 'b',
    v = 'v',

    pub fn pos(instr: Instruction) usize {
        return switch (instr) {
            .r => 0,
            .o => 1,
            .y => 2,
            .g => 3,
            .b => 4,
            .v => 5,
        };
    }

    pub fn fromPos(p: usize) Instruction {
        std.debug.assert(p < 6);
        return @fromBackingInt("roygbv"[p]);
    }

    pub fn prev(instr: Instruction) Instruction {
        if (instr == .r) return .v;
        return Instruction.fromPos(instr.pos() - 1);
    }
};

const InstructionCounter = struct {
    const Self = @This();

    counts: [6]u32 = .{ 0, 0, 0, 0, 0, 0 },

    pub fn init(program: []const u8) Self {
        var self: Self = .{};
        for (program) |instr_char| {
            if (instr_char == '\n') break;
            const instr: Instruction = @fromBackingInt(instr_char);
            self.incr(instr);
        }
        return self;
    }

    pub fn incr(self: *Self, instr: Instruction) void {
        self.counts[instr.pos()] += 1;
    }

    pub fn pop(self: *Self, instr: Instruction) bool {
        const idx = instr.pos();
        if (self.counts[idx] > 0) {
            self.counts[idx] -= 1;
            return true;
        }
        return false;
    }

    pub fn isEmpty(self: *Self) bool {
        for (self.counts) |count| {
            if (count != 0) return false;
        }
        return true;
    }
};
