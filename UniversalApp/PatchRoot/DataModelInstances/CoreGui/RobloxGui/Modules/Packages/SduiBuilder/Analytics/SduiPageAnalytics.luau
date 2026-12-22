local SduiPageTelemetryModule = require(script.Parent.Parent.Generated.SduiPageTelemetry)
local SendSduiLoadMoreFromApiFunction = SduiPageTelemetryModule.sendSdui_LoadMoreFromApi
local SendSduiMissingRootFunction = SduiPageTelemetryModule.sendSdui_MissingRoot
local SendLuaAppSduiPageContentSwitchedFunction = SduiPageTelemetryModule.sendLuaAppSdui_PageContentSwitched
local SendSduiPageLoadTimerFunction = SduiPageTelemetryModule.sendSdui_PageLoadTimer
local SendSduiPagePayloadSizeFunction = SduiPageTelemetryModule.sendSdui_PagePayloadSize
local SendSduiPageStatusFunction = SduiPageTelemetryModule.sendSdui_PageStatus
local SendSduiRequestOutcomeFunction = SduiPageTelemetryModule.sendSdui_RequestOutcome
local SendSduiRequestRetryFunction = SduiPageTelemetryModule.sendSdui_RequestRetry
local SendSduiStaleResponseDiscardedFunction = SduiPageTelemetryModule.sendSdui_StaleResponseDiscarded
local config = {
	[Enum.HttpError.OK] = "OK",
	[Enum.HttpError.InvalidUrl] = "InvalidUrl",
	[Enum.HttpError.DnsResolve] = "DnsResolve",
	[Enum.HttpError.ConnectFail] = "ConnectFail",
	[Enum.HttpError.OutOfMemory] = "OutOfMemory",
	[Enum.HttpError.TimedOut] = "Timedout",
	[Enum.HttpError.TooManyRedirects] = "TooManyRedirects",
	[Enum.HttpError.InvalidRedirect] = "InvalidRedirect",
	[Enum.HttpError.NetFail] = "NetFail",
	[Enum.HttpError.Aborted] = "Aborted",
	[Enum.HttpError.SslConnectFail] = "SslConnectFail",
	[Enum.HttpError.SslVerificationFail] = "SslVerificationFail",
	[Enum.HttpError.Unknown] = "Unknown"
}

return table.freeze({
	sendLoadTimerEvent = function(p1)
		-- upvalues: SendSduiPageLoadTimerFunction (copy)
		SendSduiPageLoadTimerFunction(p1)
	end,
	sendPageStatusEvent = function(PageKey, Route, p1, p2)
		-- upvalues: SendSduiPageStatusFunction (copy), config (copy)
		SendSduiPageStatusFunction({
			pageKey = PageKey,
			route = Route,
			statusCode = p1 or "unknown",
			httpError = if p2 then config[p2] else nil
		})
	end,
	sendPagePayloadSizeEvent = function(PageKey, Route, Buf: string)
		-- upvalues: SendSduiPagePayloadSizeFunction (copy)
		local Length: number? = nil
		
		if typeof(Buf) == "buffer" then
			Length = buffer.len(Buf)
		else
			if typeof(Buf) ~= "string" then return end
			Length = string.len(Buf)
		end
		SendSduiPagePayloadSizeFunction(Length, { pageKey = PageKey, route = Route })
	end,
	sendLoadMoreEvent = function(SurfaceKey)
		-- upvalues: SendSduiLoadMoreFromApiFunction (copy)
		SendSduiLoadMoreFromApiFunction({ surfaceKey = SurfaceKey })
	end,
	sendRequestOutcomeCounter = function(PageKey, Route, Endpoint, Outcome, p1, HttpError)
		-- upvalues: SendSduiRequestOutcomeFunction (copy), config (copy)
		SendSduiRequestOutcomeFunction({
			pageKey = PageKey,
			route = Route,
			endpoint = Endpoint,
			outcome = Outcome,
			statusCode = p1 or "unknown",
			httpError = if HttpError == nil or HttpError == Enum.HttpError.OK then nil else config[HttpError]
		})
	end,
	sendRequestRetryCounter = function(PageKey, Route, Endpoint, Attempt)
		-- upvalues: SendSduiRequestRetryFunction (copy)
		SendSduiRequestRetryFunction({
			pageKey = PageKey,
			route = Route,
			endpoint = Endpoint,
			attempt = Attempt
		})
	end,
	sendMissingRoot = function(Surface, p1, p2)
		-- upvalues: SendSduiMissingRootFunction (copy)
		SendSduiMissingRootFunction({
			surface = Surface,
			status = if p1 == "Ready" or p1 == "NotReady" or p1 == "Failed" then p1 else "unknown",
			inFlight = if p2 then "true" else "false"
		})
	end,
	sendContentSwitched = function(PageKey, Route, From, To)
		-- upvalues: SendLuaAppSduiPageContentSwitchedFunction (copy)
		SendLuaAppSduiPageContentSwitchedFunction({ pageKey = PageKey, route = Route, from = From, to = To })
	end,
	sendStaleResponseDiscarded = function(Surface, Mode, Stage)
		-- upvalues: SendSduiStaleResponseDiscardedFunction (copy)
		SendSduiStaleResponseDiscardedFunction({ surface = Surface, mode = Mode, stage = Stage })
	end
})