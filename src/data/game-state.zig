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
        state.scoreRight = 0;
        state.scoreLeft = 0;
        state.winner = null;

        // TODO: de-hardcode
        state.playerPad = &state.leftPad;
        state.aiPad = &state.rightPad;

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

    pub fn checkWinLoose() void {
        if (state.scoreLeft >= consts.winningScore) {
            state.winner = .Left;
        } else if (state.scoreRight >= consts.winningScore) {
            state.winner = .Right;
        }
    }
};

pub const GameState = struct {
    leftPad: Pad,
    rightPad: Pad,

    ball: Ball,

    scoreLeft: i32 = 0,
    scoreRight: i32 = 0,

    winner: ?enum { Left, Right } = null,

    playerPad: ?*Pad,
    aiPad: ?*Pad,
};
