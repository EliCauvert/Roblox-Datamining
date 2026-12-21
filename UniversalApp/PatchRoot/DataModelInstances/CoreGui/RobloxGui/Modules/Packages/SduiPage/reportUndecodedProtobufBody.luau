local Parent = script:FindFirstAncestor("SduiPage").Parent
local CodecsModule = require(Parent.HttpClient.codecs)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiLoadTimerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLoadTimer

return function(p1, p2, Name, p3): boolean
	-- upvalues: CodecsModule (copy), GetSduiLoadTimerFunction (copy), GetSduiLoggerFunction (copy), SduiErrorsModule (copy)
	if p1 == nil or not CodecsModule.isSuccess(p1.statusCode) or not CodecsModule.isJsonResponse(p1) then
		return false
	end
	if p3 then
		local SduiRequestStatus = GetSduiLoadTimerFunction().SduiRequestStatus
		p3.logUiResponseReceived()
		p3.updateRequestStatus(SduiRequestStatus.LoadedFromNetwork)
		p3.logResponseDecodeBegin()
		p3.logResponseDecodeEnd()
		p3.updateRequestStatus(SduiRequestStatus.FailedToLoad)
	end
	GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToDecodeResponse, {
		name = Name,
		message = `http {p1.statusCode}: response is JSON, not Protobuf`
	}, p2)
	
	return true
end