const std = @import("std");
const rl = @import("raylib");

const physicsSystem = @import("systems/physics.zig").Physics;
const GameStateManager = @import("data/game-state.zig").GameStateManager;
const RendererSystem = @import("systems/render.zig").RendererSystem;
const InputSystem = @import("systems/input.zig").InputSystem;
const AISystem = @import("systems//ai.zig");
const consts = @import("utils/consts.zig");
const movement = @import("gameplay/movement.zig");
const ballSystem = @import("gameplay/ball.zig");

var alloc: std.mem.Allocator = undefined;

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer std.debug.assert(gpa.deinit() == .ok);

    alloc = gpa.allocator();

    rl.initWindow(consts.canvasW, consts.canvasH, "pong :)");
    defer rl.closeWindow();

    rl.setTargetFPS(120);

    var physics = physicsSystem.init();

    var gameStateManager = try GameStateManager.init(alloc);
    defer gameStateManager.deinit();

    var renderer = RendererSystem.init();
    const input = InputSystem.init(
        .{ // up
            .keyDown = movement.movePlayerPadUp,
            .keyUp = movement.stopPlayerPad,
        },
        .{ // down
            .keyDown = movement.movePlayerPadDown,
            .keyUp = movement.stopPlayerPad,
        },
        .{ // pause
            .keyDown = ballSystem.toggleBall,
            .keyUp = movement.stopPlayerPad,
        },
        .{ // exit
            .keyDown = movement.movePlayerPadUp,
            .keyUp = movement.stopPlayerPad,
        },
    );

    // --- main loop
    while (!rl.windowShouldClose()) {
        physics.update();
        input.update();
        ballSystem.trackBall();
        AISystem.update();
        GameStateManager.checkWinLoose();
        try renderer.draw();
    }
    // ---
}
