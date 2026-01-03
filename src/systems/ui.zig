const rl = @import("raylib");

const GameStateManager = @import("../data/game-state.zig").GameStateManager;
const consts = @import("../utils/consts.zig");

pub fn drawScore() void {
    const state = GameStateManager.getState();

    const scoreText = rl.textFormat(
        "%d - %d",
        .{ state.scoreLeft, state.scoreRight },
    );
    const textW = rl.measureText(
        scoreText,
        32,
    );
    const halfW = @as(f32, @floatFromInt(textW)) * 0.5;
    rl.drawText(
        scoreText,
        @as(i32, consts.canvasW * 0.5) - @as(i32, @intFromFloat(halfW)),
        10,
        32,
        .{
            .r = 255,
            .g = 255,
            .b = 255,
            .a = 255,
        },
    );
}
