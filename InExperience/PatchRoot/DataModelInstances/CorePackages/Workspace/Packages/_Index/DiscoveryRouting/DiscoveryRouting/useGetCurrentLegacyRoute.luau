-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("DiscoveryRouting").Parent
local ReactModule = require(Parent.React)
local UseStoreFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local NavigationRoduxModule = require(Parent.NavigationRodux)
local SelectCurrentLegacyRouteFunction = NavigationRoduxModule.Selectors.selectCurrentLegacyRoute
local GetLegacyNavigationStoreFunction = NavigationRoduxModule.GetLegacyNavigationStore
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives

local function getCurrentLegacyRouteFromSignals()
	-- upvalues: GetLegacyNavigationStoreFunction (copy)
	return GetLegacyNavigationStoreFunction(false).getCurrentLegacyRoute(false)
end

return function()
	-- upvalues: FFlagSignalsNavP2NavigationPrimitives (copy), getCurrentLegacyRouteFromSignals (copy), UseStoreFunction (copy), ReactModule (copy), SelectCurrentLegacyRouteFunction (copy)
	if FFlagSignalsNavP2NavigationPrimitives then
		return getCurrentLegacyRouteFromSignals
	else
		local UseStoreResult = UseStoreFunction()
		
		return ReactModule.useCallback(function()
			-- upvalues: SelectCurrentLegacyRouteFunction (upval), UseStoreResult (copy)
			return SelectCurrentLegacyRouteFunction(UseStoreResult:getState())
		end, { UseStoreResult })
	end
end