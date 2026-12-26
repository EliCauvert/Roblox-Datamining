-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.3ms ]]

local Parent = script:FindFirstAncestor("RobloxAppNavigation").Parent
local RoactNavigationModule = require(Parent.RoactNavigation)
local AppNavigationRegistryModule = require(script.Parent.AppNavigationRegistry)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSignalsNavPendingLock = SharedFlagsModule.FFlagSignalsNavPendingLock
local FFlagSignalsNavHomeFlowBegin = SharedFlagsModule.FFlagSignalsNavHomeFlowBegin
local HomePageLoadTracker = if FFlagSignalsNavHomeFlowBegin then require(Parent.HomePageLoadTracker).HomePageLoadTracker else nil
local Home = require(Parent.RobloxAppEnums).AppPage.Home
local TrackStartFunction = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker.trackStart

local function isNavigationLocked(p1) --[[ Line: 40 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: FFlagSignalsNavPendingLock (copy), AppNavigationRegistryModule (copy)
	return if FFlagSignalsNavPendingLock then not p1 and AppNavigationRegistryModule.isNavigationLocked(false) else not p1 and AppNavigationRegistryModule.get().getIsNavigating(false)
end

local function beginHomeVisitIfHome(p1) --[[ Line: 48 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Home (copy), HomePageLoadTracker (copy)
	if p1 and p1.routeName == Home then
		HomePageLoadTracker.beginVisit()
	end
end

return {
	back = function(p1)
		-- upvalues: FFlagSignalsNavPendingLock (copy), AppNavigationRegistryModule (copy), RoactNavigationModule (copy), isNavigationLocked (copy)
		if not isNavigationLocked(p1) then
			AppNavigationRegistryModule.get().dispatch(RoactNavigationModule.Actions.back())
		end
	end,
	down = function(p1, p2)
		-- upvalues: FFlagSignalsNavPendingLock (copy), AppNavigationRegistryModule (copy), TrackStartFunction (copy), FFlagSignalsNavHomeFlowBegin (copy), Home (copy), HomePageLoadTracker (copy), RoactNavigationModule (copy), isNavigationLocked (copy)
		if isNavigationLocked(p2) then return end
		if TrackStartFunction then
			TrackStartFunction("NavigateTo_" .. p1.routeName, true)
		end
		if FFlagSignalsNavHomeFlowBegin and p1 and p1.routeName == Home then
			HomePageLoadTracker.beginVisit()
		end
		AppNavigationRegistryModule.get().dispatch(RoactNavigationModule.StackActions.push(p1))
	end,
	to = function(p1, p2)
		-- upvalues: FFlagSignalsNavPendingLock (copy), AppNavigationRegistryModule (copy), TrackStartFunction (copy), FFlagSignalsNavHomeFlowBegin (copy), Home (copy), HomePageLoadTracker (copy), RoactNavigationModule (copy), isNavigationLocked (copy)
		if isNavigationLocked(p2) then return end
		if TrackStartFunction then
			TrackStartFunction("NavigateTo_" .. p1.routeName, true)
		end
		if FFlagSignalsNavHomeFlowBegin and p1 and p1.routeName == Home then
			HomePageLoadTracker.beginVisit()
		end
		AppNavigationRegistryModule.get().dispatch(RoactNavigationModule.Actions.navigate(p1))
	end,
	sideways = function(p1, p2)
		-- upvalues: FFlagSignalsNavPendingLock (copy), AppNavigationRegistryModule (copy), TrackStartFunction (copy), FFlagSignalsNavHomeFlowBegin (copy), Home (copy), HomePageLoadTracker (copy), RoactNavigationModule (copy), isNavigationLocked (copy)
		if isNavigationLocked(p2) then return end
		if TrackStartFunction then
			TrackStartFunction("NavigateTo_" .. p1.routeName, true)
		end
		if FFlagSignalsNavHomeFlowBegin and p1 and p1.routeName == Home then
			HomePageLoadTracker.beginVisit()
		end
		AppNavigationRegistryModule.get().dispatch(RoactNavigationModule.Actions.navigate(p1))
	end,
	fromWebView = function(p1, p2)
		-- upvalues: FFlagSignalsNavPendingLock (copy), AppNavigationRegistryModule (copy), TrackStartFunction (copy), FFlagSignalsNavHomeFlowBegin (copy), Home (copy), HomePageLoadTracker (copy), RoactNavigationModule (copy), isNavigationLocked (copy)
		if isNavigationLocked(p2) then return end
		if TrackStartFunction then
			TrackStartFunction("NavigateTo_" .. p1.routeName, true)
		end
		if FFlagSignalsNavHomeFlowBegin and p1 and p1.routeName == Home then
			HomePageLoadTracker.beginVisit()
		end
		AppNavigationRegistryModule.get().dispatch(RoactNavigationModule.StackActions.replace(p1))
	end,
	resetStack = function(List, p1, p2)
		-- upvalues: FFlagSignalsNavPendingLock (copy), AppNavigationRegistryModule (copy), RoactNavigationModule (copy), TrackStartFunction (copy), FFlagSignalsNavHomeFlowBegin (copy), Home (copy), HomePageLoadTracker (copy), beginHomeVisitIfHome (copy), isNavigationLocked (copy)
		if isNavigationLocked(p2) then return end
		local Actions = {}
		local WrapAction = if p1 then p1.wrapAction else nil
		
		for _, Value in List do
			local NavigateResult = RoactNavigationModule.Actions.navigate(Value)
			
			if WrapAction then
				NavigateResult = WrapAction(NavigateResult, Value) or NavigateResult
			end
			table.insert(Actions, NavigateResult)
		end
		if TrackStartFunction then
			local Item = List[#List]
			
			if Item then
				TrackStartFunction("NavigateTo_" .. Item.routeName, true)
			end
		end
		if FFlagSignalsNavHomeFlowBegin then
			local Item = List[#List]
			beginHomeVisitIfHome(Item)
		end
		AppNavigationRegistryModule.get().dispatch(RoactNavigationModule.StackActions.reset({ index = #Actions, actions = Actions }))
	end,
	fromLegacyPage = function(List)
		local Params = nil
		
		for i, Value in List do
			if i ~= "name" and i ~= "rnKey" and i ~= "key" then
				if Params == nil then
					Params = {}
				end
				Params[i] = Value
			end
		end
		return {
			routeName = List.name,
			params = Params,
			key = List.rnKey or List.key
		}
	end
}