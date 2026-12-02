const std = @import("std");
const zgpu = @import("zgpu");

// Force code generation for the lifecycle and frame paths without linking Dawn
// or requiring a window or GPU on the machine running the tests.
export fn checkGraphicsContext() void {
    std.mem.doNotOptimizeAway(&zgpu.GraphicsContext.create);
    std.mem.doNotOptimizeAway(&zgpu.GraphicsContext.destroy);
    std.mem.doNotOptimizeAway(&zgpu.GraphicsContext.submit);
    std.mem.doNotOptimizeAway(&zgpu.GraphicsContext.present);
}
