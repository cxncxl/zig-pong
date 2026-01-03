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
        const state = GameStateManager.getState();

        if (state.winner != null) {
            return;
        }

        pad.position.y = mathHelpers.clamp(
            pad.position.y + pad.velocity.y * dt,
            0,
            consts.canvasH - consts.padH,
        );
    }

    fn updateBall(ball: *Ball, dt: f32) void {
        const gameState = GameStateManager.getState();

        if (gameState.winner != null) {
            return;
        }

        if (gameState.ball.state == .Idle) {
            return;
        }

        ball.position.x += ball.velocity.x * dt;
        ball.position.y += ball.velocity.y * dt;

        checkBallCollision();
    }

    /// checks collision of the ball with both pads and top/bottom walls
    fn checkBallCollision() void {
        const state = GameStateManager.getState();

        const CollisionBox = struct {
            type: enum { Wall, Pad },
            rect: rl.Rectangle,
        };

        const boxes: [4]CollisionBox = .{
            .{
                .type = .Pad,
                .rect = rl.Rectangle{
                    .x = state.leftPad.position.x,
                    .y = state.leftPad.position.y,
                    .width = consts.padW,
                    .height = consts.padH,
                },
            },
            .{
                .type = .Pad,
                .rect = rl.Rectangle{
                    .x = state.rightPad.position.x,
                    .y = state.rightPad.position.y,
                    .width = consts.padW,
                    .height = consts.padH,
                },
            },
            .{
                .type = .Wall,
                .rect = rl.Rectangle{
                    .x = 0,
                    .y = 0,
                    .width = consts.canvasW,
                    .height = 3,
                },
            },
            .{
                .type = .Wall,
                .rect = rl.Rectangle{
                    .x = 0,
                    .y = consts.canvasH - 3,
                    .width = consts.canvasW,
                    .height = 3,
                },
            },
        };

        for (boxes) |box| {
            if (rl.checkCollisionCircleRec(
                state.ball.position,
                state.ball.radius,
                box.rect,
            )) {
                if (box.type == .Pad) {
                    state.ball.velocity = rl.Vector2{
                        .x = -state.ball.velocity.x,
                        .y = state.ball.velocity.y,
                    };
                }

                if (box.type == .Wall) {
                    state.ball.velocity = rl.Vector2{
                        .x = state.ball.velocity.x,
                        .y = -state.ball.velocity.y,
                    };
                }

                break;
            }
        }
    }
};
