-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local FFlagSignalsNavP2NavigationPrimitives = require(Parent.SharedFlags).FFlagSignalsNavP2NavigationPrimitives
local NavigationCommands = if FFlagSignalsNavP2NavigationPrimitives then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local SetNavigationLockedModule = require(NavigationRodux.Thunks.SetNavigationLocked)
local ArgCheckModule = require(Parent.ArgCheck)
local CryoModule = require(Parent.Cryo)
local RoactNavigationModule = require(Parent.RoactNavigation)
local RNAdapterThunkModule = require(NavigationRodux.Thunks.RNAdapterThunk)

return function(p1, p2)
	-- upvalues: ArgCheckModule (copy), FFlagSignalsNavP2NavigationPrimitives (copy), NavigationCommands (copy), RNAdapterThunkModule (copy), SetNavigationLockedModule (copy), RoactNavigationModule (copy), CryoModule (copy)
	ArgCheckModule.isType(p1, "table", "route")
	ArgCheckModule.isTypeOrNil(p2, "boolean", "bypassNavigationLock")
	
	if FFlagSignalsNavP2NavigationPrimitives then
		return function()
			-- upvalues: NavigationCommands (upval), p1 (copy), p2 (copy)
			NavigationCommands.to(NavigationCommands.fromLegacyPage(p1[#p1]), p2)
		end
	else
		return RNAdapterThunkModule.new("NavigateToRoute", function(p3, Callback: (any) -> ())
			-- upvalues: p2 (copy), SetNavigationLockedModule (upval), p1 (copy), RoactNavigationModule (upval), CryoModule (upval)
			if not p3:getState().Navigation.lockNavigationActions or p2 then
				p3:dispatch(SetNavigationLockedModule(true))
				local v1 = p1[#p1]
				Callback(RoactNavigationModule.Actions.navigate({
					routeName = v1.name,
					params = CryoModule.Dictionary.join(v1, { name = CryoModule.None, rnKey = CryoModule.None })
				}))
			end
		end)
	end
end