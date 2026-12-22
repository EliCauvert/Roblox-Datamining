local CreatePersistedValueModule = require(script:FindFirstAncestor("ErrorRecovery").Parent.Data.createPersistedValue)

return function(p1, p2: number, p3): string
	-- upvalues: CreatePersistedValueModule (copy)
	local Flag = false
	local PersistedValueModule = CreatePersistedValueModule(p1, {
		key = "LuaAppRootErrorLastAutoRestart",
		backend = "appStorage",
		format = "text",
		identity = "keep",
		onError = function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	})
	local v1 = "claimed"
	local Success, Result = pcall(PersistedValueModule.read)
	
	if Success then
		local Number: number? = tonumber(Result)
		
		if Number and p2 - Number < p3 then
			v1 = "cooldown"
		elseif not pcall(PersistedValueModule.write, (tostring(p2))) or Flag then
			v1 = "storage_unavailable"
		end
	else
		v1 = "storage_unavailable"
	end
	PersistedValueModule.dispose()
	
	return v1
end