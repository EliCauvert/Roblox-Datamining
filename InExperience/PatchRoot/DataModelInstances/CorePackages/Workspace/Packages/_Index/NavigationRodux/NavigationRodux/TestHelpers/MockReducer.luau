-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CryoModule = require(script:FindFirstAncestor("NavigationRodux").Parent.Cryo)

return function(p1, p2)
	-- upvalues: CryoModule (copy)
	local p3 = p1 or { Navigation = { lockNavigationActions = nil } }
	
	return if p2.type == "ApplySetNavigationLocked" then if p3.Navigation.lockNavigationActions == p2.locked then p3 else {
		Navigation = CryoModule.Dictionary.join(p3.Navigation, { lockNavigationActions = p2.locked or false })
	} else p3
end