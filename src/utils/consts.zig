const rl = @import("raylib");

pub const canvasH = 600;
pub const canvasW = 800;

pub const padW = canvasW * 0.025;
pub const padH = canvasH * 0.3;

pub const padMargin = canvasH * 0.05;

pub const padSpeed = canvasH - padH;

pub const ball = .{
    .radius = canvasH * 0.015,
    .color = rl.Color{
        .r = 200,
        .g = 220,
        .b = 230,
        .a = 255,
    },
    .speed = canvasH * 0.9,
    // maximum angle for radmon ball velocity rotation simulating ball rotation
    .maxRotationDeviationDeg = 15,
};

pub const winningScore = 8;

pub const ai = .{
    // the higher - more difficult
    .velocityMultiplier = 1.5,
    // the same as above
    .maxVelocityMultiplier = 1,
};
