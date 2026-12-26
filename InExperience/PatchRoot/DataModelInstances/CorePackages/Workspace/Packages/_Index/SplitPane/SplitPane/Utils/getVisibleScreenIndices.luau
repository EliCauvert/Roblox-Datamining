-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local AppSplitViewModule = require(Parent.AppSplitView)
local _ = require(Parent.Navigation)
local IsSupportPaneScreenModule = require(script.Parent.isSupportPaneScreen)
local StackScreenRulesModule = require(script.Parent.stackScreenRules)
local _ = require(script.Parent.Parent.Hooks.useSplitLayoutStatus)
local SupportPaneMode = AppSplitViewModule.Enums.SupportPaneMode

local function isOpaqueScreen(Descriptor): boolean --[[ Line: 17 | Recovered 1 call inlined by the compiler ]]
	local Options = Descriptor.options
	
	return Options == nil or not Options.transparent and not Options.overlayEnabled
end

return function(p1, p2)
	-- upvalues: SupportPaneMode (copy), StackScreenRulesModule (copy), IsSupportPaneScreenModule (copy), isOpaqueScreen (copy)
	local T = {}
	local IsSplitEnabled = p2 ~= nil and (p2.isSplitLayoutEnabled and p2.isSplitEnabled)
	local IsRouteActiveOnPane = IsSplitEnabled and p2.isRouteActiveOnPane
	local PaneIndices = if IsRouteActiveOnPane then p2.paneIndices else {}
	local SupportPaneMode1 = if IsSplitEnabled then p2.supportPaneMode else nil
	
	if IsRouteActiveOnPane and SupportPaneMode1 ~= SupportPaneMode.Collapsed and #PaneIndices > 0 then
		T[PaneIndices[#PaneIndices]] = true
	end
	local IsSupportPaneModeMatch: boolean = IsRouteActiveOnPane and SupportPaneMode1 == SupportPaneMode.Expanded
	local TopEligibleIndex = StackScreenRulesModule.getTopEligibleIndex(p1)
	
	for i = #p1, 1, -1 do
		local v1 = p1[i]
		
		if table.find(PaneIndices, i) == nil and not StackScreenRulesModule.isScreenSkippedByStack(v1, p2) then
			if IsSplitEnabled and StackScreenRulesModule.isLiftableOverlayScreen(v1) then
				if TopEligibleIndex < i then
					T[i] = true
				end
			elseif IsSupportPaneModeMatch then
				if i <= TopEligibleIndex or not IsSplitEnabled then break end
			else
				T[i] = true
				
				if isOpaqueScreen(v1.descriptor) or IsSplitEnabled and IsSupportPaneScreenModule(v1) then
					IsSupportPaneModeMatch = true
				end
			end
		end
	end
	return T
end