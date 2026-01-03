const rl = @import("raylib");

const GameStateManager = @import("../data/game-state.zig").GameStateManager;
const consts = @import("../utils/consts.zig");

pub fn movePlayerPadUp() void {
    const state = GameStateManager.getState();
    state.playerPad.?.velocity.y = -consts.padSpeed;
}

pub fn movePlayerPadDown() void {
    const state = GameStateManager.getState();
    state.playerPad.?.velocity.y = consts.padSpeed;
}

pub fn stopPlayerPad() void {
    const state = GameStateManager.getState();
    state.playerPad.?.velocity = rl.Vector2.zero();
}
