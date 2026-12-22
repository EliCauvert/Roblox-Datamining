local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiEnvironmentModule = require(SduiBuilder.SduiEnvironment)
local config = {
	getDependencies = function(p1)
		-- upvalues: SduiEnvironmentModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
		local Dependencies = SduiEnvironmentModule.getSduiAppFunctions().getDependencies(p1)
		
		if Dependencies == nil then
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.GetNilDependencies, { message = "Getting dependencies before they were set" }, p1)
		end
		return Dependencies
	end
}

return function()
	-- upvalues: config (copy)
	return config
end