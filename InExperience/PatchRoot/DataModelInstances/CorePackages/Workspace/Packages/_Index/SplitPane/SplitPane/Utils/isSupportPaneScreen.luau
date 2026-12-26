-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SplitPaneSlot = require(script:FindFirstAncestor("SplitPane").Parent.AppSplitView).Enums.SplitPaneSlot

return function(p1): boolean
	-- upvalues: SplitPaneSlot (copy)
	return p1.descriptor.options.splitPaneEligibility == SplitPaneSlot.Support
end