const consts = @import("utils/consts.zig");

/// struct for pad data
///
/// a pad is a moving paddle on left/right side of the screen
/// which is controlled by either the player or the AI
/// and bounces tha ball
pub const Pad = struct {
    /// position of the pad
    /// the X coord must be only set during initialization
    position: struct {
        // TODO: a pad should never move by the X axis
        x: f32,
        y: f32,
    },
    /// velocity of the pad
    velocity: struct {
        x: f32,
        y: f32,
    },
    /// whether the pad is controlled by the player or the AI
    controlledBy: ControlledBy,
    /// pad's color
    collor: struct {
        /// red
        r: u8,
        /// green
        g: u8,
        /// blue
        b: u8,
        /// alpha
        a: u8,
    },

    pub fn new(
        orientation: enum { Left, Right },
        controlledBy: ControlledBy,
    ) Pad {
        const x = switch (orientation) {
            .Left => consts.padMargin,
            .Right => consts.canvasW - consts.padMargin,
        };
        const color = switch (controlledBy) {
            .Player => .{
                .r = 240,
                .g = 230,
                .b = 240,
                .a = 255,
            },
            .AI => .{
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
