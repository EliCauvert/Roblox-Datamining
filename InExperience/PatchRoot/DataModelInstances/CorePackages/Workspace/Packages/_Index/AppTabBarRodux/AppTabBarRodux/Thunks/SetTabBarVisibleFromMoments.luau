-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppTabBarRodux = script:FindFirstAncestor("AppTabBarRodux")
local ArgCheckModule = require(AppTabBarRodux.Parent.ArgCheck)
local SetTabBarVisibleModule = require(AppTabBarRodux.Actions.SetTabBarVisible)

return function(TabBarVisible)
	-- upvalues: ArgCheckModule (copy), SetTabBarVisibleModule (copy)
	ArgCheckModule.isType(TabBarVisible, "boolean", "SetTabBarVisibleFromMoments.isVisible")
	
	return function(p1)
		-- upvalues: TabBarVisible (copy), SetTabBarVisibleModule (upval)
		if p1:getState().TabBarVisible ~= TabBarVisible then
			p1:dispatch(SetTabBarVisibleModule(TabBarVisible))
		end
	end
end