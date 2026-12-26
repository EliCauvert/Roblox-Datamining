-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local ReactModule = require(Parent.React)
local AppTabBarRoduxModule = require(Parent.AppTabBarRodux)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local SetTabBarVisibleFunction = AppTabBarRoduxModule.Actions.SetTabBarVisible

return function(p1)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), SetTabBarVisibleFunction (copy)
	local UseDispatchResult = UseDispatchFunction()
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseDispatchResult (copy), SetTabBarVisibleFunction (upval)
		if p1 then
			UseDispatchResult(SetTabBarVisibleFunction(false))
		end
		return function()
			-- upvalues: p1 (upval), UseDispatchResult (upval), SetTabBarVisibleFunction (upval)
			if p1 then
				UseDispatchResult(SetTabBarVisibleFunction(true))
			end
		end
	end, { p1, UseDispatchResult })
end