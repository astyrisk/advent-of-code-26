// I used AI for this

const std = @import("std");
const input = @embedFile("input1.txt");

const Grid = struct {

    width: usize,
    height: usize,
    cells: []bool,
    trees: std.ArrayList(usize),

    fn init(allocator: std.mem.Allocator) !Grid{
        var width: usize = 0;
        for (input) |c| {
            if (c == '\n' or c == '\r') break;
            width += 1;
        }

        var height: usize = 0;
        for (input) |c| {
            if (c == '\n') height += 1;
        }

        const cells = try allocator.alloc(bool, width * height);
        @memset(cells, false);

        var trees: std.ArrayList(usize) = .empty;
        var y: usize = 0;
        var x: usize = 0;

        for(input) |c| {
            if (c == '\n') {
                y += 1;
                x = 0;
                continue;
            }

            if (c == '\r') continue;

            if (c == '#') {
                const idx = y * width + x;
                cells[idx] = true;
                try trees.append(allocator, idx);
            }
            x += 1;
        }

        return .{
            .width = width,
            .height = height,
            .cells = cells,
            .trees = trees,
        };
    }

    fn deinit(self: *Grid, allocator: std.mem.Allocator) void {
        allocator.free(self.cells);
        self.trees.deinit(allocator);
    }

    fn isTree(self: *const Grid, x: isize, y: isize) bool {
        if (x < 0 or y < 0) return false;
        const ux: usize = @intCast(x);
        const uy: usize = @intCast(y);
        if (ux >= self.width or uy >= self.height) return false;
        return self.cells[uy * self.width + ux];
    }

    fn countRotatedSquares(self: *const Grid) usize {
        var hits: usize = 0;
        const n = self.trees.items.len;

        for (0..n)  |i| {
            for (i + 1..n) |j| {
                const a_idx = self.trees.items[i];
                const b_idx = self.trees.items[j];

                const ax: isize = @intCast(a_idx % self.width); // col
                const ay: isize = @intCast(a_idx / self.width); // row
                const bx: isize = @intCast(b_idx % self.width);
                const by: isize = @intCast(b_idx / self.width);

                const dx = bx - ax;
                const dy = by - ay;

                if (self.isTree(bx - dy, by + dx) and 
                    self.isTree(ax - dy, ay + dx))
                {
                    hits += 1;
                }

                if (self.isTree(bx + dy, by - dx) and 
                    self.isTree(ax + dy, ay - dx))
                {
                    hits += 1;
                }
            }
        }

        return hits / 4;
    }
};

pub fn main() !void {
    var gpa: std.heap.DebugAllocator(.{}) = .init;
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var grid = try Grid.init(allocator);
    defer grid.deinit(allocator);

    const part2 = grid.countRotatedSquares();
    std.debug.print("Part 2: {d}\n",  .{part2});
}
