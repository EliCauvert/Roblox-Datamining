-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local _ = require(Parent.Navigation)
local SharedFlagsModule = require(Parent.SharedFlags)
local IsSupportPaneScreenModule = require(script.Parent.isSupportPaneScreen)
local FFlagEnableSplitPaneStackFallbackFix = SharedFlagsModule.FFlagEnableSplitPaneStackFallbackFix

return function(p1, p2, p3): number
	-- upvalues: FFlagEnableSplitPaneStackFallbackFix (copy), IsSupportPaneScreenModule (copy)
	local NoP1: boolean = if FFlagEnableSplitPaneStackFallbackFix then p3 and not p2 else not p2
	for i = #p1, 1, -1 do
		local v1 = p1[i]
		
		if not NoP1 or not IsSupportPaneScreenModule(v1) then
			local Options = v1.descriptor.options
			
			if not Options.transparent and not Options.overlayEnabled then
				return i
			end
		end
	end
	return 0
end