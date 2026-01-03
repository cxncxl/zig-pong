const std = @import("std");

pub const Logger = struct {
    alloc: std.mem.Allocator,

    pub fn init(alloc: std.mem.Allocator) Logger {
        return Logger{
            .alloc = alloc,
        };
    }

    pub fn log(self: *Logger, comptime format: []const u8, args: anytype) !void {
        const str = try std.fmt.allocPrint(self.alloc, format, args);
        defer self.alloc.free(str);

        std.debug.print(
            "[INFO] {s}\n",
            .{str},
        );
    }
};
