-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Impressions").Parent
local ReactModule = require(Parent.React)
local ImpressionsTrackerModule = require(script.Parent.ImpressionsTracker)
local ImpressionsTrackerWithoutNavigationModule = require(script.Parent.ImpressionsTrackerWithoutNavigation)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseViewportBoundsFunction = require(Parent.ViewportUtils).useViewportBounds
local SignalsReactModule = require(Parent.SignalsReact)
local GetShortcutBarStatusStoreFunction = require(Parent.AppShortcutBarStore).GetShortcutBarStatusStore
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagUnifyShortcutBarFixImpressions = SharedFlagsModule.FFlagUnifyShortcutBarFixImpressions
local FFlagOptionalNavigation = SharedFlagsModule.FFlagOptionalNavigation
local FFlagLuaAppSduiGameDwell = SharedFlagsModule.FFlagLuaAppSduiGameDwell

return function(p1)
	-- upvalues: FFlagOptionalNavigation (copy), UseNavigationFunction (copy), FFlagUnifyShortcutBarFixImpressions (copy), SignalsReactModule (copy), GetShortcutBarStatusStoreFunction (copy), UseViewportBoundsFunction (copy), FFlagLuaAppSduiGameDwell (copy), ReactModule (copy), ImpressionsTrackerWithoutNavigationModule (copy), ImpressionsTrackerModule (copy)
	local UseNavigationResult = if FFlagOptionalNavigation then UseNavigationFunction() else nil
	local UseSignalStateResult = if FFlagUnifyShortcutBarFixImpressions then SignalsReactModule.useSignalState(GetShortcutBarStatusStoreFunction(false).getShortcutBarReservedHeight) else nil
	local Data = {
		pageContext = p1.pageContext,
		parentRef = p1.parentRef,
		impressionsTag = p1.impressionsTag,
		scrollViewPositionChangedSignal = p1.scrollViewPositionChangedSignal,
		sendImpressions = p1.sendImpressions,
		dataUpdatedTimestamp = p1.dataUpdatedTimestamp,
		viewPortBounds = UseViewportBoundsFunction(nil, p1.ignoreBottomInset, nil, if FFlagUnifyShortcutBarFixImpressions then UseSignalStateResult else nil)
	}
	
	if FFlagLuaAppSduiGameDwell then
		Data.visibilityObserver = p1.visibilityObserver
	end
	if FFlagOptionalNavigation and UseNavigationResult == nil then
		Data.pageContext = nil
		
		return ReactModule.createElement(ImpressionsTrackerWithoutNavigationModule, Data)
	else
		return ReactModule.createElement(ImpressionsTrackerModule, Data)
	end
end