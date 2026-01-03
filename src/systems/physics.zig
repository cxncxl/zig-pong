const rl = @import("raylib");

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
        self.dt = rl.getFrameTime();
        self.fps = @floatFromInt(rl.getFPS());
    }
};
