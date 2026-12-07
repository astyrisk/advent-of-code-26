const std = @import("std");
const input = @embedFile("input1.txt");

pub fn main() !void {
    var gpa = std.heap.DebugAllocator(.{}).init;
    defer std.debug.assert(gpa.deinit() == .ok);

    const allocator = gpa.allocator();

    var list: std.ArrayList(i64) = .empty;
    defer list.deinit(allocator);

    var lines = std.em.tokenizeAny(u8, input, "\r\n");

    while (lines.next()) |line| {
        const x: i64 = try std.fmt.parseInt(i64, line, 10);
        try list.append(allocator, x);
    }

    for (list.items) |value| {
        std.debug.print("{}\n", .{value});
    }
}
