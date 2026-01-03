const rl = @import("raylib");

const GameState = @import("../data/game-state.zig").GameState;
const GameStateManager = @import("../data/game-state.zig").GameStateManager;
const UI = @import("ui.zig");
const consts = @import("../utils/consts.zig");

/// A system responsible for renderign game object based on the game state
pub const RendererSystem = struct {
    gameState: *GameState,

    pub fn init() RendererSystem {
        return RendererSystem{
            .gameState = GameStateManager.getState(),
        };
    }

    pub fn draw(self: *RendererSystem) !void {
        rl.beginDrawing();
        rl.clearBackground(.{
            .r = 18,
            .g = 18,
            .b = 18,
            .a = 255,
        });

        rl.drawRectangle(
            @intFromFloat(self.gameState.leftPad.position.x),
            @intFromFloat(self.gameState.leftPad.position.y),
            @intFromFloat(consts.padW),
            @intFromFloat(consts.padH),
            self.gameState.leftPad.color,
        );
        rl.drawRectangle(
            @intFromFloat(self.gameState.rightPad.position.x),
            @intFromFloat(self.gameState.rightPad.position.y),
            @intFromFloat(consts.padW),
            @intFromFloat(consts.padH),
            self.gameState.rightPad.color,
        );

        rl.drawCircleV(
            self.gameState.ball.position,
            self.gameState.ball.radius,
            self.gameState.ball.color,
        );

        UI.drawScore();
        UI.drawWinner();

        rl.endDrawing();
    }
};
