-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("SplitPane").Parent
local NavigationModule = require(Parent.Navigation)
local RoactNavigationModule = require(Parent.RoactNavigation)
local Constants = require(Parent.NavigationRodux).Constants
local SplitPaneSlot = require(Parent.AppSplitView).Enums.SplitPaneSlot
local FFlagAXFixSplitPaneHomeTryOnReset = require(Parent.SharedFlags).FFlagAXFixSplitPaneHomeTryOnReset
local ViewState = NavigationModule.ViewState
local TempRnSwitchNavigatorName = Constants.TempRnSwitchNavigatorName

local function getUpdatedNavigation(Navigation) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	local DangerouslyGetParentResult = if Navigation._dangerouslyGetParent then Navigation._dangerouslyGetParent() else nil
	local Key = if Navigation.state == nil then nil else Navigation.state.key
	
	return DangerouslyGetParentResult and Key and DangerouslyGetParentResult.getChildNavigation(Key) or Navigation
end

local function resolveOptions(p1)
	-- upvalues: TempRnSwitchNavigatorName (copy), RoactNavigationModule (copy), getUpdatedNavigation (copy)
	local Descriptor = p1.descriptor
	local State = Descriptor.state
	
	if State == nil or State.routeName ~= TempRnSwitchNavigatorName or Descriptor.navigation == nil then
		return Descriptor.options
	else
		local Navigation = Descriptor.navigation
		local UpdatedNavigation = getUpdatedNavigation(Navigation)
		
		return RoactNavigationModule.getActiveChildNavigationOptions(UpdatedNavigation) or {}
	end
end

return function(p1): boolean
	-- upvalues: ViewState (copy), FFlagAXFixSplitPaneHomeTryOnReset (copy), resolveOptions (copy), SplitPaneSlot (copy)
	for i = #p1, 1, -1 do
		local v1 = p1[i]
		
		if v1.viewState == ViewState.Closing then
			if FFlagAXFixSplitPaneHomeTryOnReset then
				local ResolveOptionsResult = resolveOptions(v1)
				
				if ResolveOptionsResult.splitPaneEligibility == nil and not ResolveOptionsResult.transparent and not ResolveOptionsResult.overlayEnabled then
					return false
				end
			end
		else
			local ResolveOptionsResult = resolveOptions(v1)
			local SplitPaneEligibility = ResolveOptionsResult.splitPaneEligibility
			
			if SplitPaneEligibility ~= nil or not ResolveOptionsResult.transparent and not ResolveOptionsResult.overlayEnabled then
				if SplitPaneEligibility == SplitPaneSlot.Content then
					return true
				end
				if SplitPaneEligibility == nil then
					return false
				end
			end
		end
	end
	return false
end