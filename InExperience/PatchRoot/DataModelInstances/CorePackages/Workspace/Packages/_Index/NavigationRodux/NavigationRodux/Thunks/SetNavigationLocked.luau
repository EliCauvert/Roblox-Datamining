-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local ApplySetNavigationLockedModule = require(NavigationRodux.Actions.ApplySetNavigationLocked)
local ArgCheckModule = require(Parent.ArgCheck)

return function(p1)
	-- upvalues: ArgCheckModule (copy), ApplySetNavigationLockedModule (copy)
	ArgCheckModule.isType(p1, "boolean", "locked")
	
	return function(p2)
		-- upvalues: ApplySetNavigationLockedModule (upval), p1 (copy)
		p2:dispatch(ApplySetNavigationLockedModule(p1))
	end
end