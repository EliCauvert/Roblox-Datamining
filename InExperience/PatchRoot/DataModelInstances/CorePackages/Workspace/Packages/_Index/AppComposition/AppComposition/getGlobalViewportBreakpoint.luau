-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppComposition = script:FindFirstAncestor("AppComposition")
local Parent = AppComposition.Parent
local DisplayModule = require(Parent.Display)
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.Foundation)
local FFlagAppCompositionContainerWidth = require(Parent.SharedFlags).FFlagAppCompositionContainerWidth
local CreateBreakpointComputedModule = require(AppComposition.createBreakpointComputed)
local ResolveBreakpointModule = require(AppComposition.resolveBreakpoint)

return if FFlagAppCompositionContainerWidth then CreateBreakpointComputedModule(function(p1)
	-- upvalues: DisplayModule (copy)
	return DisplayModule.GetDisplayStore(p1).getDesignSpaceViewportWidth(p1)
end) else SignalsModule.createComputed(function(p1)
	-- upvalues: DisplayModule (copy), ResolveBreakpointModule (copy)
	return ResolveBreakpointModule((DisplayModule.GetDisplayStore(p1).getDesignSpaceViewportWidth(p1)))
end)