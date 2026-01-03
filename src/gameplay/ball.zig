const rl = @import("raylib");

const GameStateManager = @import("../data/game-state.zig").GameStateManager;
const consts = @import("../utils/consts.zig");

pub fn toggleBall() void {
    const state = GameStateManager.getState();
    if (state.ball.state != .Idle) {
        return;
    }

    orientBall();
    releaseBall();
}

pub fn orientBall() void {
    const state = GameStateManager.getState();

    // imaginary flip a coin, 0 is heads, 1 is tails
    const coinFlip = rl.getRandomValue(0, 1);
    const playingPad = switch (coinFlip) {
        0 => state.leftPad, // if heads, point the ball to the left pad
        1 => state.rightPad, // otherwise, point the ball to the right pad
        else => unreachable,
    };

    // ball's velocity is now set to a vector pointing to the pad
    state.ball.velocity = rl.Vector2{
        .x = playingPad.position.x - state.ball.position.x,
        .y = (playingPad.position.y + (consts.padH * 0.5)) - state.ball.position.y,
    };

    // normalize the velocity
    state.ball.velocity = rl.Vector2.normalize(state.ball.velocity);

    // multiply the velocity by the ball's speed
    state.ball.velocity = rl.Vector2.scale(state.ball.velocity, consts.ball.speed);
}

pub fn releaseBall() void {
    const state = GameStateManager.getState();

    state.ball.state = .InGame;
}

pub fn takeoutBall() void {
    const state = GameStateManager.getState();

    state.ball.state = .Idle;
    state.ball.position = rl.Vector2{
        .x = consts.canvasW / 2,
        .y = consts.canvasH / 2 + @as(
            f32,
            @floatFromInt(
                rl.getRandomValue(0, @as(f32, @floatFromInt(consts.canvasW)) * 0.25),
            ),
        ),
    };
    state.ball.velocity = rl.Vector2.zero();
}

pub fn trackBall() void {
    const state = GameStateManager.getState();

    if (state.ball.position.x < 0) {
        state.scoreRight += 1;
        takeoutBall();
    } else if (state.ball.position.x > consts.canvasW) {
        state.scoreLeft += 1;
        takeoutBall();
    }
}
