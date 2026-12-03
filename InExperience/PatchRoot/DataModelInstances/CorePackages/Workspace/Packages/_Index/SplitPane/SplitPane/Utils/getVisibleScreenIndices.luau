local Parent = script:FindFirstAncestor("SplitPane").Parent
local AppSplitViewModule = require(Parent.AppSplitView)
local _ = require(Parent.Navigation)
local IsSupportPaneScreenModule = require(script.Parent.isSupportPaneScreen)
local StackScreenRulesModule = require(script.Parent.stackScreenRules)
local _ = require(script.Parent.Parent.Hooks.useSplitLayoutStatus)
local SupportPaneMode = AppSplitViewModule.Enums.SupportPaneMode

local function _(p1): boolean
	local Options = p1.options
	
	return Options == nil or not Options.transparent and not Options.overlayEnabled
end

return function(p1, p2)
	-- upvalues: SupportPaneMode (copy), StackScreenRulesModule (copy), IsSupportPaneScreenModule (copy)
	local t = {}
	local IsSplitEnabled = p2 ~= nil and (p2.isSplitLayoutEnabled and p2.isSplitEnabled)
	local IsRouteActiveOnPane = IsSplitEnabled and p2.isRouteActiveOnPane
	local PaneIndices = if IsRouteActiveOnPane then p2.paneIndices else {}
	local SupportPaneMode1 = if IsSplitEnabled then p2.supportPaneMode else nil
	
	if IsRouteActiveOnPane and SupportPaneMode1 ~= SupportPaneMode.Collapsed and #PaneIndices > 0 then
		t[PaneIndices[#PaneIndices]] = true
	end
	local IsSupportPaneModeMatch: boolean = IsRouteActiveOnPane and SupportPaneMode1 == SupportPaneMode.Expanded
	local TopEligibleIndex = StackScreenRulesModule.getTopEligibleIndex(p1)
	
	for i = #p1, 1, -1 do
		local v1 = p1[i]
		
		if table.find(PaneIndices, i) == nil and not StackScreenRulesModule.isScreenSkippedByStack(v1, p2) then
			if IsSplitEnabled and StackScreenRulesModule.isLiftableOverlayScreen(v1) then
				if TopEligibleIndex < i then
					t[i] = true
				end
			elseif not IsSupportPaneModeMatch then
				t[i] = true
				local Options = v1.descriptor.options
				
				if Options == nil or not Options.transparent and not Options.overlayEnabled or IsSplitEnabled and IsSupportPaneScreenModule(v1) then
					IsSupportPaneModeMatch = true
				end
			elseif i <= TopEligibleIndex or not IsSplitEnabled then break end
		else
			continue
		end
	end
	return t
end