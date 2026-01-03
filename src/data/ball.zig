const rl = @import("raylib");

const consts = @import("../utils/consts.zig");

/// structure that represents the ball
pub const Ball = struct {
    position: rl.Vector2,
    velocity: rl.Vector2,
    radius: f32,
    color: rl.Color,

    pub fn new() Ball {
        return Ball{
            // TODO: must be at either one of the pads
            .position = rl.Vector2{
                .x = consts.canvasW / 2,
                .y = consts.canvasH / 2,
            },
            .velocity = rl.Vector2.zero(),
            .radius = consts.ball.radius,
            .color = consts.ball.color,
        };
    }
};
