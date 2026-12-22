local GetErrorRecoveryModule = require(script.Parent.getErrorRecovery)
local ErrorRecovery = require(script:FindFirstAncestor("ErrorRecovery").Parent.Host.createLogger)("ErrorRecovery")

return function(p1)
	-- upvalues: GetErrorRecoveryModule (copy), ErrorRecovery (copy)
	local Success, Result = pcall(p1)
	
	if Success then
		return Result
	end
	local Success1, Result1 = pcall(GetErrorRecoveryModule)
	
	if Success1 then
		Result1.startupCaught(Result)
	else
		ErrorRecovery.error(`the app bootstrap threw before a runtime host was set: {tostring(Result)}`)
	end
	return nil
end