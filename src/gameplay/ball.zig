const GameStateManager = @import("../data/game-state.zig").GameStateManager;

pub fn toggleBall() void {
    const state = GameStateManager.getState();
    if (state.ball.state != .Idle) {
        return;
    }

    GameStateManager.orientBall();
    GameStateManager.releaseBall();
}
