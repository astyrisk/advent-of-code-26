const std = @import("std");
const program = @embedFile("input-2.txt");

const pattern = "roygbv";

const order: []const u8 = "rvbgyo";

fn order_index(c: u8) usize {
    for (order, 0..) |ch, i| {
        if (ch == c) return (i);
    }

    std.debug.panic("invalid: {c}", .{c});
}

fn cmp(_: void, a: u8, b: u8) bool {
    return order_index(a) < order_index(b);
}

fn sort_program(allocator: std.mem.Allocator, s: []const u8) ![]u8{
    const buf = try allocator.dupe(u8, s);
    std.mem.sort(u8, buf, {}, cmp);
    return buf;
}

pub fn main() !void {
    var gpa: std.heap.DebugAllocator(.{}) = .init;
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const program_trimmed = std.mem.trimEnd(u8, program, "\n\r");
    const program_sorted = try sort_program(allocator, program_trimmed);
    defer allocator.free(program_sorted);

    std.debug.print("program_sorted {s}: \n", .{program_sorted});

    var program_i: usize = 0;
    var pattern_i: usize = 1;

    while (program_i < program_sorted.len) : (pattern_i += 1) {
        const r = @rem(pattern_i, 6);

        // std.debug.print("program char: {c}, pattern char: {c}, program i: {d} pattern i: {d} \n", .{program_sorted[program_i], pattern[r], program_i, pattern_i});

        if (program_sorted[program_i] ==  pattern[r]) {
            program_i += 1;
        }
    }

    std.debug.print("{d}\n", .{pattern_i - 1});
}
