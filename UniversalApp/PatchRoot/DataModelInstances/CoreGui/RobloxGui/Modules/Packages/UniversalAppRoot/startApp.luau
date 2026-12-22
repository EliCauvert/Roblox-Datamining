local Parent = script:FindFirstAncestor("UniversalAppRoot").Parent
local GetErrorRecoveryModule = require(Parent.ErrorRecovery.getErrorRecovery)
local RunStartupModule = require(Parent.ErrorRecovery.runStartup)
local CreateAppModule = require(script.Parent.createApp)

return function(Callback, p1)
	-- upvalues: RunStartupModule (copy), GetErrorRecoveryModule (copy), CreateAppModule (copy)
	local StartupWatch = p1.startupWatch
	local RunStartupModuleResult = RunStartupModule(function()
		-- upvalues: Callback (copy), StartupWatch (copy), GetErrorRecoveryModule (upval), CreateAppModule (upval), p1 (copy)
		Callback()
		
		if StartupWatch ~= nil then
			GetErrorRecoveryModule().setStartupWatch(StartupWatch)
		end
		return CreateAppModule(p1)
	end)
	
	if RunStartupModuleResult == nil and StartupWatch ~= nil then
		StartupWatch.stop()
	end
	return RunStartupModuleResult
end