local ErrorRecoveryErrorRecovery = require(script:FindFirstAncestor("ErrorRecovery").Parent.Host.hostScoped)("ErrorRecovery.errorRecovery", (require(script.Parent.createErrorRecovery)))

return function()
	-- upvalues: ErrorRecoveryErrorRecovery (copy)
	return ErrorRecoveryErrorRecovery.get()
end