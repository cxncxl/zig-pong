const std = @import("std");
const rl = @import("raylib");

const physicsSystem = @import("systems/physics.zig").Physics;
const GameStateManager = @import("data/game-state.zig").GameStateManager;
const RendererSystem = @import("systems/render.zig").RendererSystem;
const InputSystem = @import("systems/input.zig").InputSystem;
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

    var gameStateManager = try GameStateManager.init(alloc);
    defer gameStateManager.deinit();

    var renderer = RendererSystem.init();
    const input = InputSystem.init(
        .{ // up
            .keyDown = movePlayerPadUp,
            .keyUp = stopPlayerPad,
        },
        .{ // down
            .keyDown = movePlayerPadDown,
            .keyUp = stopPlayerPad,
        },
        .{
            .keyDown = movePlayerPadUp,
            .keyUp = stopPlayerPad,
        },
        .{
            .keyDown = movePlayerPadUp,
            .keyUp = stopPlayerPad,
        },
    );
    // var log = logger.init(alloc);

    rl.setTargetFPS(60);

    // --- main loop
    while (!rl.windowShouldClose()) {
        physics.update();
        input.update();
        try renderer.draw();
    }
    // ---
}

fn movePlayerPadUp() void {
    const state = GameStateManager.getState();
    state.playerPad.?.velocity.y = -consts.padSpeed;
}

fn movePlayerPadDown() void {
    const state = GameStateManager.getState();
    state.playerPad.?.velocity.y = consts.padSpeed;
}

fn stopPlayerPad() void {
    const state = GameStateManager.getState();
    state.playerPad.?.velocity = rl.Vector2.zero();
}
