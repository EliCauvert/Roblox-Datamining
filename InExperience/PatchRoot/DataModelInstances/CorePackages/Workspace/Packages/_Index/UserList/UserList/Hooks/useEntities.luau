-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserList = script:FindFirstAncestor("UserList")
local ReactModule = require(UserList.Parent.React)
local _ = require(UserList.Common.Enums)
local _ = require(UserList.Common.Types)

return function(p1)
	-- upvalues: ReactModule (copy)
	return (ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local EntitiesMap = {}
		
		for _, Value in p1 do
			EntitiesMap[Value.id] = Value
		end
		return { entitiesMap = EntitiesMap }
	end, { p1 }))
end