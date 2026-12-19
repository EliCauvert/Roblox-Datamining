local PlatformFlagsModule = require(script:FindFirstAncestor("AppShell").Parent.PlatformFlags.PlatformFlags)
local v1: number = if PlatformFlagsModule.FFlagFoundationFloatingElevationLayer then 600 else 400
local Start: number = if PlatformFlagsModule.FFlagFoundationSpatialModelV2 then 7000 else v1

return { start = Start, snackbar = Start + 10 }