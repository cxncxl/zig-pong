const rl = @import("raylib");

const GameState = @import("../data/game-state.zig").GameState;
const GameStateManager = @import("../data/game-state.zig").GameStateManager;
const Pad = @import("../data/pad.zig").Pad;
const Ball = @import("../data/ball.zig").Ball;
const mathHelpers = @import("../utils/math.zig");
const consts = @import("../utils/consts.zig");

/// Physics data + logic
/// mainly used for fetching FPS
pub const Physics = struct {
    dt: f32,
    fps: f32,

    /// creates a new empty physics system instance
    pub fn init() Physics {
        return Physics{
            .dt = 0.0,
            .fps = 0.0,
        };
    }

    /// updates dt and FPS, must be called at the end of each frame
    pub fn update(self: *Physics) void {
        const gameState = GameStateManager.getState();

        self.fetchFPS();

        updatePad(&gameState.leftPad, self.dt);
        updatePad(&gameState.rightPad, self.dt);

        updateBall(&gameState.ball, self.dt);
    }

    fn fetchFPS(self: *Physics) void {
        self.dt = rl.getFrameTime();
        self.fps = @floatFromInt(rl.getFPS());
    }

    fn updatePad(pad: *Pad, dt: f32) void {
        pad.position.y = mathHelpers.clamp(
            pad.position.y + pad.velocity.y * dt,
            0,
            consts.canvasH - consts.padH,
        );
    }

    /// TODO: implement
    fn updateBall(ball: *Ball, dt: f32) void {
        const gameState = GameStateManager.getState();

        if (gameState.ball.state == .Idle) {
            return;
        }

        ball.position.x += ball.velocity.x * dt;
        ball.position.y += ball.velocity.y * dt;
    }
};
