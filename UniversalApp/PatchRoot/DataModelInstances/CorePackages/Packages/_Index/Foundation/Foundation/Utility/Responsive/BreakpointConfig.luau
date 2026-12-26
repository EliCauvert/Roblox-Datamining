-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local BreakpointShortNameModule = require(Foundation.Enums.BreakpointShortName)

return {
	shortNames = {
		[BreakpointModule.XSmall] = BreakpointShortNameModule.xs,
		[BreakpointModule.Small] = BreakpointShortNameModule.sm,
		[BreakpointModule.Medium] = BreakpointShortNameModule.md,
		[BreakpointModule.Large] = BreakpointShortNameModule.lg,
		[BreakpointModule.XLarge] = BreakpointShortNameModule.xl,
		[BreakpointModule.XXLarge] = BreakpointShortNameModule.xxl
	},
	widths = {
		[BreakpointModule.XSmall] = 360,
		[BreakpointModule.Small] = 600,
		[BreakpointModule.Medium] = 1140,
		[BreakpointModule.Large] = 1520,
		[BreakpointModule.XLarge] = 1920,
		[BreakpointModule.XXLarge] = math.huge
	},
	order = {
		BreakpointModule.XSmall, BreakpointModule.Small, BreakpointModule.Medium,
		BreakpointModule.Large, BreakpointModule.XLarge, BreakpointModule.XXLarge
	}
}