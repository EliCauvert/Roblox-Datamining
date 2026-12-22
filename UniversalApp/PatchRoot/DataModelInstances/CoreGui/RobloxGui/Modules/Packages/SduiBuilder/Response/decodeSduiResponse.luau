local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoadTimerModule = require(SduiBuilder.Response.SduiLoadTimer)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)

return function(p1)
	-- upvalues: SduiLoadTimerModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	local SurfaceKey = p1.surfaceKey
	local ConfigCacheKey = p1.configCacheKey or p1.surfaceKey
	local DecodeResponseFunction = p1.decodeResponse
	local LoadTimer = p1.loadTimer
	
	if LoadTimer then
		LoadTimer.logResponseDecodeBegin()
	end
	local Success, Result = pcall(function()
		-- upvalues: DecodeResponseFunction (copy), p1 (copy)
		return (DecodeResponseFunction(p1.body))
	end)
	
	if LoadTimer then
		LoadTimer.logResponseDecodeEnd()
	end
	if not Success then
		if LoadTimer then
			LoadTimer.updateRequestStatus(SduiLoadTimerModule.SduiRequestStatus.FailedToLoad)
		end
		SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToDecodeResponse, { name = ConfigCacheKey, message = Result }, SurfaceKey)
		error("Failed to decode")
	end
	return Result
end