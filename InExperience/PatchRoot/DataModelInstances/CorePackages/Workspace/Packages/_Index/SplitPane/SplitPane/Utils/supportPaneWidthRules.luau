-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local FoundationModule = require(Parent.Foundation)
local AppCompositionModule = require(Parent.AppComposition)
local SharedFlagsModule = require(Parent.SharedFlags)
local Breakpoint = FoundationModule.Enums.Breakpoint
local ResolveBreakpointFunction = AppCompositionModule.resolveBreakpoint
local FFlagEnableSplitPane = SharedFlagsModule.FFlagEnableSplitPane
local Large = Breakpoint.Large
local Map = {
	[Breakpoint.XSmall] = 1,
	[Breakpoint.Small] = 2,
	[Breakpoint.Medium] = 3,
	[Breakpoint.Large] = 4,
	[Breakpoint.XLarge] = 5,
	[Breakpoint.XXLarge] = 6
}

local function isBreakpointAtLeast(p1, p2): boolean
	-- upvalues: Map (copy)
	return (Map[p2] or 0) <= (Map[p1] or 0)
end

return {
	isSplitEnabledForWidth = function(A: number): boolean
		return A >= 800
	end,
	shouldDefaultToCollapsed = function(p1): boolean
		-- upvalues: FFlagEnableSplitPane (copy), ResolveBreakpointFunction (copy), Large (copy), Map (copy)
		if FFlagEnableSplitPane then
			local Entry = Map[ResolveBreakpointFunction(p1)] or 0
			
			return not ((Map[Large] or 0) <= Entry)
		else
			return false
		end
	end
}