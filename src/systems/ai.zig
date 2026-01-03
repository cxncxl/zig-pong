const GameStateManager = @import("../data/game-state.zig").GameStateManager;
const mathUtils = @import("../utils/math.zig");
const consts = @import("../utils/consts.zig");

pub fn update() void {
    const state = GameStateManager.getState();

    if (state.aiPad == null) {
        return;
    }

    const ballY = state.ball.position.y;
    const selfY = state.aiPad.?.position.y + (consts.padH * 0.5);

    const dy = ballY - selfY;

    state.aiPad.?.velocity.y = mathUtils.clamp(
        dy * consts.ai.velocityMultiplier,
        -consts.padSpeed * consts.ai.maxVelocityMultiplier,
        consts.padSpeed * consts.ai.maxVelocityMultiplier,
    );
}
