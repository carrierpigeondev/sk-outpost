const std = @import("std");
const DelayedWriteStruct = @import("dwrite.zig").DelayedWriteStruct;

pub const Level = enum(u8) {
    _00 = 0,
    _01,
    _02,
    _03,

    pub fn required(self: Level) usize {
        return switch (self) {
            ._00 => 100,
            ._01 => 200,
            ._02 => 300,
            ._03 => 400,
        };
    }

    pub fn name(self: Level) []const u8 {
        return switch (self) {
            ._00 => "Sea Sponge",
            ._01 => "Nematode",
            ._02 => "Fruitfly",
            ._03 => "Pigeon",
        };
    }

    pub fn reward(self: Level) []const u8 {
        return switch (self) {
            ._00 => @embedFile("rewards/_01.txt"),
            ._01 => @embedFile("rewards/_02.txt"),
            ._02 => @embedFile("rewards/_03.txt"),
            ._03 => @embedFile("rewards/_04.txt"),
        };
    }

    pub fn from(points: usize) ?Level {
        var level: ?Level = null;
        for (std.meta.tags(Level)) |c| {
            if (points >= c.required()) level = c;
        }
        return level;
    }
};

pub fn checkRewards(previous: usize, current: usize, dw: DelayedWriteStruct) !void {
    var buffer: [1024]u8 = undefined;
    for (std.meta.tags(Level)) |l| {
        if (previous < l.required() and current >= l.required()) {
            dw.write(try std.fmt.bufPrint(&buffer, "\nCongratulations! You have been rewarded with the {s} Level!\n\n", .{l.name()}));

            try std.Io.File.stdout().writeStreamingAll(dw.io, l.reward());
            dw.write("\n");
        }
    }
}