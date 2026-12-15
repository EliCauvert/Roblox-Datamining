local Parent = script:FindFirstAncestor("SplitPane").Parent
local AppSplitViewModule = require(Parent.AppSplitView)
local NavigationModule = require(Parent.Navigation)
local Constants = require(Parent.NavigationRodux).Constants
local FFlagSplitPaneTopOverlayOnScreen = require(Parent.SharedFlags).FFlagSplitPaneTopOverlayOnScreen
local _ = require(script.Parent.Parent.Hooks.useSplitLayoutStatus)
local GetCurrentNavigationStateFunction = NavigationModule.getCurrentNavigationState
local SupportPaneMode = AppSplitViewModule.Enums.SupportPaneMode
local TempRnSwitchNavigatorName = Constants.TempRnSwitchNavigatorName
local config = { isOnScreen = false }

local function _(p1)
	-- upvalues: TempRnSwitchNavigatorName (copy), GetCurrentNavigationStateFunction (copy)
	local Descriptor = p1.descriptor
	local State = Descriptor.state
	
	if State == nil or State.routeName ~= TempRnSwitchNavigatorName then
		return Descriptor.key
	else
		local CurrentNavigationState = GetCurrentNavigationStateFunction(State)
		
		return if CurrentNavigationState == nil or CurrentNavigationState.key == nil then Descriptor.key else CurrentNavigationState.key
	end
end

return function(p1, ContentTopCandidate, p2, p3)
	-- upvalues: SupportPaneMode (copy), FFlagSplitPaneTopOverlayOnScreen (copy), config (copy), TempRnSwitchNavigatorName (copy), GetCurrentNavigationStateFunction (copy)
	local v1 = false
	local ContentTopCandidate1 = nil
	local PaneIndice = nil
	local SupportPaneMode1 = nil
	
	if p1 ~= nil then
		SupportPaneMode1 = p1.supportPaneMode
		
		if p1.isRootAppStack and p1.isSplitEnabled then
			ContentTopCandidate1 = p1.contentTopCandidate or p1.splitPrimaryIndex
			
			if p1.isRouteActiveOnPane then
				PaneIndice = p1.paneIndices[#p1.paneIndices]
			end
			v1 = ContentTopCandidate1 ~= nil or PaneIndice ~= nil
		end
	end
	if not v1 then
		return nil
	end
	local IsContentTopCandidateMatch: boolean = ContentTopCandidate == PaneIndice or ContentTopCandidate == ContentTopCandidate1 and SupportPaneMode1 ~= SupportPaneMode.Expanded
	
	if FFlagSplitPaneTopOverlayOnScreen and p3 ~= nil and ContentTopCandidate1 ~= nil then
		IsContentTopCandidateMatch = IsContentTopCandidateMatch or ContentTopCandidate1 < ContentTopCandidate and p3[ContentTopCandidate] == true
	end
	if not IsContentTopCandidateMatch then
		return config
	end
	local config1 = { isOnScreen = true }
	local Descriptor = p2.descriptor
	local State = Descriptor.state
	local Key = nil
	
	if State == nil or State.routeName ~= TempRnSwitchNavigatorName then
		Key = Descriptor.key
	else
		local CurrentNavigationState = GetCurrentNavigationStateFunction(State)
		Key = if CurrentNavigationState == nil or CurrentNavigationState.key == nil then Descriptor.key else CurrentNavigationState.key
	end
	config1.currentRouteKey = Key
	
	return config1
end