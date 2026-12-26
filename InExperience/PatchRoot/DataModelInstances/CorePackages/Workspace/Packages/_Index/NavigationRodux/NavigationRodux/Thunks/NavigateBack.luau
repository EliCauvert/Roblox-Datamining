-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local NavigationCommands = if FFlagSignalsNavP2NavigationPrimitives then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local SetNavigationLockedModule = require(NavigationRodux.Thunks.SetNavigationLocked)
local ArgCheckModule = require(Parent.ArgCheck)
local RoactNavigationModule = require(Parent.RoactNavigation)
local RNAdapterThunkModule = require(NavigationRodux.Thunks.RNAdapterThunk)

return function(p1)
	-- upvalues: ArgCheckModule (copy), FFlagSignalsNavP2NavigationPrimitives (copy), NavigationCommands (copy), RNAdapterThunkModule (copy), SetNavigationLockedModule (copy), RoactNavigationModule (copy)
	ArgCheckModule.isTypeOrNil(p1, "boolean", "bypassNavigationLock")
	
	if FFlagSignalsNavP2NavigationPrimitives then
		return function(_)
			-- upvalues: NavigationCommands (upval), p1 (copy)
			NavigationCommands.back(p1)
		end
	else
		return RNAdapterThunkModule.new("NavigateBack", function(p2, Callback: (any) -> ())
			-- upvalues: p1 (copy), SetNavigationLockedModule (upval), RoactNavigationModule (upval)
			if not p2:getState().Navigation.lockNavigationActions or p1 then
				p2:dispatch(SetNavigationLockedModule(true))
				Callback(RoactNavigationModule.Actions.back())
			end
		end)
	end
end