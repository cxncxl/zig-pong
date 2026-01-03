const rl = @import("raylib");

const consts = @import("../utils/consts.zig");

/// structure that represents the ball
pub const Ball = struct {
    position: rl.Vector2,
    velocity: rl.Vector2,
    radius: f32,
    color: rl.Color,

    pub fn new(
        at: enum {
            LeftPad,
            RightPad,
        },
    ) Ball {
        const x = switch (at) {
            .LeftPad => @as(f32, consts.padMargin + consts.padW + consts.ball.radius),
            .RightPad => @as(f32, consts.canvasW - consts.padMargin - consts.padW - consts.ball.radius),
        };

        return Ball{
            // TODO: must be at either one of the pads
            .position = rl.Vector2{
                .x = x,
                .y = consts.canvasH / 2,
            },
            .velocity = rl.Vector2.zero(),
            .radius = consts.ball.radius,
            .color = consts.ball.color,
        };
    }
};
