-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local RoduxModule = require(script:FindFirstAncestor("RoduxSquads").Parent.Rodux)

return function(p1)
	-- upvalues: RoduxModule (copy)
	local Storage = p1.storage
	assert(Storage ~= nil, "Persist storage is required")
	
	return RoduxModule.makeActionCreator((Storage.memStorageKey or "") .. "PersistAndUpdateState", function()
		return {}
	end)
end