const rl = @import("raylib");

const GameStateManager = @import("../data/game-state.zig").GameStateManager;
const consts = @import("../utils/consts.zig");

pub fn drawScore() void {
    const state = GameStateManager.getState();

    const scoreText = rl.textFormat(
        "%d - %d",
        .{ state.scoreLeft, state.scoreRight },
    );
    drawText(
        @as(i32, consts.canvasW / 2),
        scoreText,
    );
}

pub fn drawWinner() void {
    const state = GameStateManager.getState();

    if (state.winner == null) {
        return;
    }

    const winnerText = "You won!";
    const looserText = "You lost!";

    drawText(
        @as(i32, consts.canvasW * 0.25),
        switch (state.winner.?) {
            .Left => winnerText,
            .Right => looserText,
        },
    );

    drawText(
        @as(i32, consts.canvasW * 0.75),
        switch (state.winner.?) {
            .Left => looserText,
            .Right => winnerText,
        },
    );
}

fn drawText(cx: i32, text: [:0]const u8) void {
    const textW = rl.measureText(
        text,
        32,
    );
    const halfW = @as(f32, @floatFromInt(textW)) * 0.5;
    rl.drawText(
        text,
        cx - @as(i32, @intFromFloat(halfW)),
        10,
        32,
        .{
            .r = 255,
            .g = 255,
            .b = 255,
            .a = 255,
        },
    );
}
