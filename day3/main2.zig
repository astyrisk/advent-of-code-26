const std = @import("std");
const forest = @embedFile("input4.txt");

fn print(comptime fmt: []const u8, args: anytype) void {
    std.debug.print(fmt, args);
}

var tl: usize = 0;
var tr: usize = 0;
var bl: usize = 0;
var br: usize = 0;

var cnt: i64 = 0;

pub fn main() !void {
    var size: usize = 0;
    for (forest, 0..) |c, i| {
        if (c == '\n' or c == '\r') {
            size = i + 1;
            break;
        }
    }

    for (forest, 0..) |c, i| {
        if (c == '#') {
            print("discovered a tree at: {d}\n", .{i});

            tl = i + 1;
            tr = (i/size + 1) * size;

            for (forest[tl..tr], tl..tr) |c_2, i_2| {
                const distance: usize = i_2 - i;
                if (c_2 == '#') {
                    print("discovered another tree at: {d} with distance of: {d}\n", .{i_2, distance});
                    bl = (size * distance + i);
                    br = (size * distance + i_2);
                    if (bl >= forest.len or br >= forest.len)  {
                        break;
                    }
                    if (forest[bl] == '#' and forest[br] == '#') {
                        cnt += 1;
                    }
                }
            }
        }

    }
    print("total forests: {d}\n", .{cnt});
}
