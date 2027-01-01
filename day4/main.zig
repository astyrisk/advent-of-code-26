const std = @import("std");
const input = @embedFile("input.txt");
const print = std.debug.print;

// TODO: use KMP solution.
// Refs:
// https://cp-algorithms.com/string/prefix-function.html
// Knuth, Morris & Pratt, "Fast Pattern Matching in Strings" (1977)
// https://doi.org/10.1137/0206024
fn kmp(line: []const u8) void {
    _ = line;
}

// TODO: use the Z-array; kept here for reference.
fn zFunction(line: []const u8, allocator: std.mem.Allocator) !void {
    var z: std.ArrayList(usize) = .empty;
    defer z.deinit(allocator);

    try z.resize(allocator, line.len);
    z.items[0] = line.len;

    var x: usize = 0;
    var y: usize = 0;

    for (1..line.len) |k| {
        z.items[k] = if (y < k) 0 else @min(y - k + 1, z.items[k - x]);

        while (k + z.items[k] < line.len and line[z.items[k]] == line[k + z.items[k]]) {
            z.items[k] += 1;
        }

        if (z.items[k] > 0 and k + z.items[k] - 1 > y) {
            x = k;
            y = k + z.items[k] - 1;
        }
    }

    for (z.items) |e| {
        print("{d} ", .{e});
    }

    print("{s} \n", .{line});
}

fn isValid(line: []const u8, k: usize) bool {
    if (k > line.len) return true;

    var residue: usize = 0;
    while (residue < k) : (residue += 1) {
        var color: u8 = 0;
        var pos: usize = residue;

        while (pos < line.len) : (pos += k) {
            if (line[pos] == '?') continue;

            if (color == 0) {
                color = line[pos];
            } else if (color != line[pos]) {
                return false;
            }
        }
    }

    return true;
}

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    const cleaned = try std.mem.replaceOwned(u8, allocator, input, "\n", "");
    defer allocator.free(cleaned);

    var seen: std.bit_set.StaticBitSet(256) = .empty;
    for (cleaned) |c| {
        seen.set(c);
    }

    // k is at least the number of distinct characters and at most n
    var k: usize = seen.count();
    while (k <= cleaned.len) : (k += 1) {
        if (isValid(cleaned, k)) break;
    }

    print("k is {d}\n", .{k});
}
