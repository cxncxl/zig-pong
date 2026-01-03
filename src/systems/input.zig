const rl = @import("raylib");

/// system for handling player input
pub const InputSystem = struct {
    up: keyHandler,
    down: keyHandler,
    pause: keyHandler,
    exit: keyHandler,

    pub fn init(
        up: keyHandler,
        down: keyHandler,
        pause: keyHandler,
        exit: keyHandler,
    ) InputSystem {
        return .{
            .up = up,
            .down = down,
            .pause = pause,
            .exit = exit,
        };
    }

    /// TODO: implement
    pub fn update(self: *const InputSystem) void {
        if (rl.isKeyDown(rl.KeyboardKey.w)) {
            self.up.keyDown();
        }

        if (rl.isKeyReleased(rl.KeyboardKey.w)) {
            self.up.keyUp.?();
        }

        if (rl.isKeyDown(rl.KeyboardKey.s)) {
            self.down.keyDown();
        }

        if (rl.isKeyReleased(rl.KeyboardKey.s)) {
            self.down.keyUp.?();
        }

        if (rl.isKeyPressed(rl.KeyboardKey.space)) {
            self.pause.keyDown();
        }

        if (rl.isKeyPressed(rl.KeyboardKey.escape)) {
            self.exit.keyDown();
        }
    }
};

const keyHandler = struct {
    /// handler for key being pressed
    keyDown: fn () void,
    /// handler for key being released
    keyUp: ?fn () void,
};
