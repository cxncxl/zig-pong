const rl = @import("raylib");

const winH = 600;
const winW = 800;

pub fn main() !void {
    rl.initWindow(winW, winH, "pong :)");
    defer rl.closeWindow();

    // rl.setTargetFPS(60); // TODO: figure out

    while (!rl.windowShouldClose()) {
        rl.beginDrawing();
        rl.clearBackground(.{
            .r = 18,
            .g = 18,
            .b = 18,
            .a = 255,
        });
        rl.endDrawing();
    }
}
