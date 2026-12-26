-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CryoModule = require(script:FindFirstAncestor("UserProfiles").Parent.Cryo)

return function(p1, p2)
	-- upvalues: CryoModule (copy)
	local Where = CryoModule.List.findWhere(p1.userProfiles, function(p3, _): boolean
		-- upvalues: p2 (copy)
		return p3.id == tostring(p2)
	end)
	
	return p1.userProfiles[Where] or {}
end