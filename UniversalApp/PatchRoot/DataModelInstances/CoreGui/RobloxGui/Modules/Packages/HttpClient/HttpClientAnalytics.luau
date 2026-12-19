local HostFlagsModule = require(script:FindFirstAncestor("HttpClient").Parent.PlatformFlags.hostFlags)
local HttpClientTelemetryModule = require(script.Parent.Generated.HttpClientTelemetry)
local SendLuaHttpClientPayloadSizeFunction = HttpClientTelemetryModule.sendLuaHttpClient_PayloadSize
local SendLuaHttpClientRequestStatusFunction = HttpClientTelemetryModule.sendLuaHttpClient_RequestStatus
local SendLuaHttpClientRequestTimerFunction = HttpClientTelemetryModule.sendLuaHttpClient_RequestTimer
local config = {
	[Enum.HttpError.OK] = "OK",
	[Enum.HttpError.InvalidUrl] = "InvalidUrl",
	[Enum.HttpError.DnsResolve] = "DnsResolve",
	[Enum.HttpError.ConnectFail] = "ConnectFail",
	[Enum.HttpError.OutOfMemory] = "OutOfMemory",
	[Enum.HttpError.TimedOut] = "TimedOut",
	[Enum.HttpError.TooManyRedirects] = "TooManyRedirects",
	[Enum.HttpError.InvalidRedirect] = "InvalidRedirect",
	[Enum.HttpError.NetFail] = "NetFail",
	[Enum.HttpError.Aborted] = "Aborted",
	[Enum.HttpError.SslConnectFail] = "SslConnectFail",
	[Enum.HttpError.SslVerificationFail] = "SslVerificationFail",
	[Enum.HttpError.Unknown] = "Unknown"
}

local function _(p1: number): boolean
	return p1 > 0 and (p1 >= 10000 or math.random(1, 10000) <= p1)
end

local _ = function(Buf: string)
	return if typeof(Buf) == "buffer" then buffer.len(Buf) elseif typeof(Buf) == "string" then string.len(Buf) else nil
end

local _ = function(p1: number)
	return if p1 == nil then nil else p1 * 1000
end

return table.freeze({
	defaultAnalytics = function(AnalyticsKey, Method, _, p1, DurationMs, Status)
		-- upvalues: SendLuaHttpClientRequestTimerFunction (copy), HostFlagsModule (copy), SendLuaHttpClientRequestStatusFunction (copy), config (copy), SendLuaHttpClientPayloadSizeFunction (copy)
		local Timing = if p1 then p1.timing else nil
		local IsRetried = if Timing then Timing.isRetried else nil
		local QueueSec = if Timing then Timing.queueSec else nil
		local ScaledQueueSec = if QueueSec == nil then nil else QueueSec * 1000
		local NameLookupSec = if Timing then Timing.nameLookupSec else nil
		local ScaledNameLookupSec = if NameLookupSec == nil then nil else NameLookupSec * 1000
		local ConnectSec = if Timing then Timing.connectSec else nil
		local ScaledConnectSec = if ConnectSec == nil then nil else ConnectSec * 1000
		local TlsHandshakeSec = if Timing then Timing.tlsHandshakeSec else nil
		local ScaledTlsHandshakeSec = if TlsHandshakeSec == nil then nil else TlsHandshakeSec * 1000
		local SendSec = if Timing then Timing.sendSec else nil
		local ScaledSendSec = if SendSec == nil then nil else SendSec * 1000
		local ReceiveSec = if Timing then Timing.receiveSec else nil
		local ScaledReceiveSec = if ReceiveSec == nil then nil else ReceiveSec * 1000
		local RoundTripSec = if Timing then Timing.roundTripSec else nil
		SendLuaHttpClientRequestTimerFunction({
			analyticsKey = AnalyticsKey,
			method = Method,
			durationMs = DurationMs,
			status = Status,
			DurationInQueue = ScaledQueueSec,
			DurationNameLookup = ScaledNameLookupSec,
			DurationConnect = ScaledConnectSec,
			DurationSSLHandshake = ScaledTlsHandshakeSec,
			DurationMakeRequest = ScaledSendSec,
			DurationReceiveResponse = ScaledReceiveSec,
			RoundTripTime = if RoundTripSec == nil then nil else RoundTripSec * 1000,
			WasRequestRetried = if IsRetried == nil then nil elseif IsRetried then 1 else 0
		})
		local HostFlagsModuleResult = HostFlagsModule()
		local FIntLuaHttpClientRequestStatusEventHundredthsPercent: number = HostFlagsModuleResult.FIntLuaHttpClientRequestStatusEventHundredthsPercent
		
		if FIntLuaHttpClientRequestStatusEventHundredthsPercent > 0 and (FIntLuaHttpClientRequestStatusEventHundredthsPercent >= 10000 or FIntLuaHttpClientRequestStatusEventHundredthsPercent >= math.random(1, 10000)) then
			SendLuaHttpClientRequestStatusFunction({
				analyticsKey = AnalyticsKey,
				method = Method,
				status = Status,
				statusCode = if p1 then p1.statusCode else "unknown",
				httpError = if p1 and p1.httpError then config[p1.httpError] else nil
			})
		end
		local Length = nil
		if p1 then
			local ResponseBody: string = p1.responseBody
			Length = if typeof(ResponseBody) == "buffer" then buffer.len(ResponseBody) elseif typeof(ResponseBody) == "string" then string.len(ResponseBody) else nil
		else
			Length = nil
		end
		if Length ~= nil then
			local FIntLuaHttpClientPayloadSizeEventHundredthsPercent: number = HostFlagsModuleResult.FIntLuaHttpClientPayloadSizeEventHundredthsPercent
			
			if FIntLuaHttpClientPayloadSizeEventHundredthsPercent > 0 and (FIntLuaHttpClientPayloadSizeEventHundredthsPercent >= 10000 or FIntLuaHttpClientPayloadSizeEventHundredthsPercent >= math.random(1, 10000)) then
				SendLuaHttpClientPayloadSizeFunction(Length, { analyticsKey = AnalyticsKey })
			end
		end
	end
})