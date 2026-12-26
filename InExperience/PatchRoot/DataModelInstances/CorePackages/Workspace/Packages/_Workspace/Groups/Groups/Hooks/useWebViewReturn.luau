-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("Groups").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local _ = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local Signal, Signal2 = require(Parent.Signals).createSignal(0)

return function(p1)
	-- upvalues: ReactModule (copy), RoactNavigationModule (copy), AppPage (copy), Signal2 (copy), Signal (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), RoactNavigationModule (upval), AppPage (upval), Signal2 (upval), Signal (upval)
		local AddListenerResult = p1.addListener(RoactNavigationModule.Events.Action, function(p2)
			-- upvalues: AppPage (upval), Signal2 (upval), Signal (upval)
			local LastState = p2.lastState
			
			if LastState and LastState.routeName == AppPage.GenericWebPage then
				Signal2(Signal(false) + 1)
			end
		end)
		
		return function()
			-- upvalues: AddListenerResult (copy)
			AddListenerResult.remove()
		end
	end, { p1 })
	
	return Signal
end