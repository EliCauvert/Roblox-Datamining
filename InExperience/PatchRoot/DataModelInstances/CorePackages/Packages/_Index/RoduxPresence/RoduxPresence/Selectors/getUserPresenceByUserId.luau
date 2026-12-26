-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetDeepValueModule = require(script:FindFirstAncestor("RoduxPresence").getDeepValue)

return function(p1)
	-- upvalues: GetDeepValueModule (copy)
	local KeyPath = p1.keyPath
	
	return function(p2, p3)
		-- upvalues: GetDeepValueModule (upval), KeyPath (copy)
		return GetDeepValueModule(p2, KeyPath .. ".byUserId")[p3]
	end
end