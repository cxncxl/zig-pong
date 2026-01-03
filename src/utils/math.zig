/// clamps a value between min and max
pub fn clamp(
    value: anytype,
    min: @TypeOf(value),
    max: @TypeOf(value),
) @TypeOf(value) {
    return @max(min, @min(value, max));
}
