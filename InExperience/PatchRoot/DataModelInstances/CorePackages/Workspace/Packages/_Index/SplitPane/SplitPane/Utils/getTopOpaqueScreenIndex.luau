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
		local IsSupportPaneScreenModule1 = NoP1 and IsSupportPaneScreenModule(v1)
		
		if not IsSupportPaneScreenModule1 then
			local Options = v1.descriptor.options
			IsSupportPaneScreenModule1 = Options.transparent or Options.overlayEnabled
		end
		if not IsSupportPaneScreenModule1 then
			return i
		end
	end
	return 0
end