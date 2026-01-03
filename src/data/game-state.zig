const Pad = @import("pad.zig").Pad;

pub const GameState = struct {
    leftPad: Pad,
    rightPad: Pad,

    pub fn init() GameState {
        return GameState{
            .leftPad = Pad.new(.Left, .Player),
            .rightPad = Pad.new(.Right, .AI),
        };
    }
};
