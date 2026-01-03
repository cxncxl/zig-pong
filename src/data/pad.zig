const rl = @import("raylib");

const consts = @import("../utils/consts.zig");

/// struct for pad data
///
/// a pad is a moving paddle on left/right side of the screen
/// which is controlled by either the player or the AI
/// and bounces tha ball
pub const Pad = struct {
    /// position of the pad
    /// the X coord must be only set during initialization
    position: rl.Vector2,
    velocity: rl.Vector2,
    /// whether the pad is controlled by the player or the AI
    controlledBy: ControlledBy,
    /// pad's color
    color: rl.Color,

    pub fn new(
        orientation: enum { Left, Right },
        controlledBy: ControlledBy,
    ) Pad {
        const x = switch (orientation) {
            .Left => @as(f32, consts.padMargin),
            .Right => @as(f32, consts.canvasW - consts.padMargin - consts.padW),
        };
        const color = switch (controlledBy) {
            .Player => rl.Color{
                .r = 240,
                .g = 230,
                .b = 240,
                .a = 255,
            },
            .AI => rl.Color{
                .r = 245,
                .g = 200,
                .b = 200,
                .a = 255,
            },
        };

        return Pad{
            .position = .{
                .x = x,
                .y = (consts.canvasH / 2) - (consts.padH / 2),
            },
            .velocity = .{
                .x = 0,
                .y = 0,
            },
            .controlledBy = controlledBy,
            .color = color,
        };
    }
};

const ControlledBy = enum { Player, AI };
