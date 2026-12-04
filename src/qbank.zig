const std = @import("std");
const dwrite = @import("dwrite.zig");
const DelayedWriteStruct = dwrite.DelayedWriteStruct;

pub const Question = struct {
    prompt: []const u8,
    answers: []const []const u8,
    dw: DelayedWriteStruct,

    pub const Result = enum {
        correct,
        incorrect,
        skipped,
    };

    pub fn until_correct(self: Question, io: std.Io) !bool {
        var buffer: [1024]u8 = undefined;
        var stdin = std.Io.File.stdin().reader(io, &buffer);

        while (true) {
            switch (try self.ask(&stdin.interface)) {
                .correct => return true,
                .skipped => return false,
                .incorrect => self.dw.write(
                    "Sorry, that is not correct. Try again, or type \"skip\" to skip this one (you won't get points).\n",
                ),
            }
        }
    }

    pub fn ask(self: Question, reader: *std.Io.Reader) !Result {
        self.dw.write(self.prompt);
        const input = try reader.takeDelimiter('\n') orelse return error.EndOfStream;

        const user_input = std.mem.trim(u8, input, " \t\r\n");
        if (std.ascii.eqlIgnoreCase(user_input, "skip"))
            return .skipped;

        return if (self.check(user_input)) .correct else .incorrect;
    }

    pub fn check(self: Question, given: []const u8) bool {
        for (self.answers) |target| {
            if (std.ascii.eqlIgnoreCase(given, target))
                return true;
        }
        return false;
    }
};