local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local CreateLoggerModule = require(Parent.Host.createLogger)
local CreatePersistedValueModule = require(Parent.Data.createPersistedValue)
local ErrorRecoveryAnalyticsModule = require(script.Parent.ErrorRecoveryAnalytics)
local ErrorRecovery = CreateLoggerModule("ErrorRecovery")
local config = {
	root_error = "root_error",
	starter_death = "starter_death"
}
table.freeze(config)

local function createPending(p1, Callback)
	-- upvalues: CreatePersistedValueModule (copy)
	return CreatePersistedValueModule(p1, {
		key = "LuaAppPendingStartupFatalError",
		backend = "appStorage",
		format = "text",
		identity = "keep",
		onError = function()
			-- upvalues: Callback (copy)
			if Callback then
				Callback()
			end
		end
	})
end

return table.freeze({
	save = function(p1, Kind)
		-- upvalues: createPending (copy), ErrorRecoveryAnalyticsModule (copy)
		local Flag = false
		local Pending = createPending(p1, function()
			-- upvalues: Flag (ref)
			Flag = true
		end)
		local Success = pcall(Pending.write, Kind)
		Pending.dispose()
		
		if not Success or Flag then
			ErrorRecoveryAnalyticsModule.sendLuaAppStartupFatalError({ kind = Kind })
		end
	end,
	reportPending = function(p1)
		-- upvalues: createPending (copy), config (copy), ErrorRecovery (copy), ErrorRecoveryAnalyticsModule (copy)
		local Pending = createPending(p1, nil)
		local Success, Result = pcall(Pending.read)
		
		if not Success or type(Result) ~= "string" or Result == "" then
			Pending.dispose()
			
			return
		end
		pcall(Pending.clear)
		Pending.dispose()
		local Entry = config[Result]
		
		if Entry == nil then
			ErrorRecovery.warning(`the pending startup fatal error has an unknown kind: {Result}`)
			
			return
		else
			ErrorRecoveryAnalyticsModule.sendLuaAppStartupFatalError({ kind = Entry })
		end
	end
})