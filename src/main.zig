const std = @import("std");

// provides a condition for the user to get points
pub const Target = struct {
    hash: []const u8,
    path: []const u8,
    value: i8,
};

pub fn main(init: std.process.Init) !void {

}