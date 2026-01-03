const std = @import("std");
const rl = @import("raylib");

const physicsSystem = @import("systems/physics.zig").Physics;
const GameState = @import("data/game-state.zig").GameState;
const logger = @import("utils/logger.zig").Logger;
const consts = @import("utils/consts.zig");

var alloc: std.mem.Allocator = undefined;

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer std.debug.assert(gpa.deinit() == .ok);

    alloc = gpa.allocator();

    rl.initWindow(consts.canvasW, consts.canvasH, "pong :)");
    defer rl.closeWindow();

    var physics = physicsSystem.init();
    var state = GameState.init();
    // var log = logger.init(alloc);

    rl.setTargetFPS(60); // TODO: figure out

    // --- main loop
    while (!rl.windowShouldClose()) {
        rl.beginDrawing();
        rl.clearBackground(.{
            .r = 18,
            .g = 18,
            .b = 18,
            .a = 255,
        });

        physics.update();

        rl.endDrawing();
    }
    // ---
}
