const std = @import("std");

const Pad = @import("pad.zig").Pad;

pub const GameState = struct {
    leftPad: Pad,
    rightPad: Pad,

    playerPad: *Pad,

    /// has to be freed then
    pub fn init(alloc: std.mem.Allocator) !*GameState {
        var gameState = try alloc.create(GameState);

        gameState.leftPad = Pad.new(.Left, .Player);
        gameState.rightPad = Pad.new(.Right, .AI);

        // TODO: de-hardcode
        gameState.playerPad = &gameState.leftPad;

        return gameState;
    }
};
