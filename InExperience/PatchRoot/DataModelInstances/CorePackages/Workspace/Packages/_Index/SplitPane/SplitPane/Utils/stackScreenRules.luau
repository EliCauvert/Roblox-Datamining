-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local _ = require(Parent.Navigation)
local SharedFlagsModule = require(Parent.SharedFlags)
local IsSupportPaneScreenModule = require(script.Parent.isSupportPaneScreen)
local _ = require(script.Parent.Parent.Hooks.useSplitLayoutStatus)
local FFlagEnableSplitPaneStackFallbackFix = SharedFlagsModule.FFlagEnableSplitPaneStackFallbackFix
local FFlagSplitPaneIneligibleStackFallback = SharedFlagsModule.FFlagSplitPaneIneligibleStackFallback

return {
	isLiftableOverlayScreen = function(p1): boolean
		local Options = p1.descriptor.options
		
		return Options ~= nil and Options.transparent and not Options.overlayEnabled and Options.splitPaneEligibility == nil
	end,
	getTopEligibleIndex = function(p1): number
		for i = #p1, 1, -1 do
			local Options = p1[i].descriptor.options
			
			if Options ~= nil and Options.splitPaneEligibility ~= nil then
				return i
			end
		end
		return 0
	end,
	isScreenSkippedByStack = function(p2, p3): boolean
		-- upvalues: IsSupportPaneScreenModule (copy), FFlagEnableSplitPaneStackFallbackFix (copy), FFlagSplitPaneIneligibleStackFallback (copy)
		return p3 ~= nil and not p3.isSplitLayoutEnabled and IsSupportPaneScreenModule(p2) and ((not FFlagEnableSplitPaneStackFallbackFix or p3.wasSplitPaneAvailable) and not (FFlagSplitPaneIneligibleStackFallback and not p3.isSplitEnabled))
	end
}