const std = @import("std");

const print = std.debug.print;
const input = "abcabca";

pub fn naive() void {
    var prefix_len: usize = 1;

    while (prefix_len <= input.len) : (prefix_len += 1) {
        const current_prefix = input[0..prefix_len];
        var valid = true;
        var i: usize = prefix_len;

        while (i < input.len) : (i += prefix_len) {
            const window_end = @min(i + prefix_len, input.len);
            const window = input[i..window_end];

            if (!std.mem.eql(u8, current_prefix[0..window.len], window)) {
                valid = false;
                break;
            }
        }

        if (valid) {
            print("{d}", .{prefix_len});
        }
    }
    print("\n", .{});
}

pub fn zalgorithm() void {
    var x: usize = 0;
    var y: usize = 0;
    var z: [input.len]usize = undefined;
    if (input.len > 0) z[0] = input.len;

    for(1..input.len) |i| {
        z[i] = if (y < i) 0 else @min(y - i + 1, z[i - x]);

        while (i + z[i] < input.len and input[z[i]] == input[i+z[i]]) {
            z[i] += 1;
        }

        if (z[i] > 0 and i + z[i] - 1 > y) {
            x = i;
            y = i + z[i] - 1;
        }
    }

    for (1..input.len) |p| {
        if (p + z[p] == input.len) {
            print("{d}", .{p});
        }
    }
    print("{d}\n", .{input.len});
}

pub fn main() void {
    naive();
    zalgorithm();
}
