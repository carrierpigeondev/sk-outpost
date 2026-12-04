const std = @import("std");

/// (character)  char: u8\
/// (multiplier) x: i64
pub const Punctuation = struct {
    char: u8,
    x: i64,
};

pub const DelayedWriteStruct = struct {
    ms: i64,
    io: std.Io,
    punctuations: []const Punctuation,

    pub fn write(self: DelayedWriteStruct, text: []const u8) void {
        dwrite_phrase(text, self.ms, self.io, self.punctuations);
    }
};

/// delayed write
///
/// delayed writes a character
pub fn dwrite(char: u8, ms: i64, io: std.Io) void {
    std.Io.File.stdout().writeStreamingAll(io, &.{char}) catch {}; // do not fail
    io.sleep(.fromMilliseconds(ms), .awake) catch {}; // simply do not wait if it fails
}

/// delayed write word
///
/// delayed write, but pauses more whenever punctuation is reached
pub fn dwrite_phrase(text: []const u8, ms: i64, io: std.Io, punctuations: ?[]const Punctuation) void {
    for (text) |char| {
        var ms_actual = ms;
        for (punctuations.?) |p| { if (p.char == char) { ms_actual *= p.x; }}
        dwrite(char, ms_actual, io);
    }
}

pub fn wait_on_user(io: std.Io) !void {
    var buffer: [1024]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(io, &buffer);
    _ = try stdin.interface.discardDelimiterInclusive('\n');
}