const std = @import("std");
const rl = @import("raylib");

const Pad = @import("pad.zig").Pad;
const Ball = @import("ball.zig").Ball;
const consts = @import("../utils/consts.zig");

var state: *GameState = undefined;

pub const GameStateManager = struct {
    alloc: std.mem.Allocator,

    pub fn init(alloc: std.mem.Allocator) !GameStateManager {
        state = try alloc.create(GameState);

        state.leftPad = Pad.new(.Left, .Player);
        state.rightPad = Pad.new(.Right, .AI);
        state.ball = Ball.new();

        // TODO: de-hardcode
        state.playerPad = &state.leftPad;

        return GameStateManager{
            .alloc = alloc,
        };
    }

    pub fn deinit(self: *GameStateManager) void {
        self.alloc.destroy(state);
    }

    pub fn getState() *GameState {
        return state;
    }

    pub fn orientBall() void {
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
        state.ball.state = .InGame;
    }

    pub fn takeoutBall() void {
        state.ball.state = .Idle;
        state.ball.position = rl.Vector2{
            .x = consts.canvasW / 2,
            .y = consts.canvasH / 2,
        };
        state.ball.velocity = rl.Vector2.zero();
    }
};

pub const GameState = struct {
    leftPad: Pad,
    rightPad: Pad,

    ball: Ball,

    playerPad: ?*Pad,
};
