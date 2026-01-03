const rl = @import("raylib");

const consts = @import("../utils/consts.zig");
const Pad = @import("pad.zig").Pad;

/// structure that represents the ball
pub const Ball = struct {
    position: rl.Vector2,
    velocity: rl.Vector2,
    radius: f32,
    color: rl.Color,
    state: enum { Idle, InGame },

    pub fn new() Ball {
        return Ball{
            .position = rl.Vector2{
                .x = consts.canvasW / 2,
                .y = consts.canvasH / 2,
            },
            .velocity = rl.Vector2.zero(),
            .radius = consts.ball.radius,
            .color = consts.ball.color,
            .state = .Idle,
        };
    }
};
