-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local TelemetryService = game:GetService("TelemetryService")
local _ = require(script.Parent.types)
local LuaHttpClientRequestTimerEventHundredthsPercent = game:DefineFastInt("LuaHttpClientRequestTimerEventHundredthsPercent", 0)
game:DefineFastInt("LuaHttpClientRequestStatusEventHundredthsPercent", 0)
game:DefineFastInt("LuaHttpClientPayloadSizeEventHundredthsPercent", 0)

local function shouldSample(LuaHttpClientPayloadSizeEventHundredthsPercentFastInt: number): boolean --[[ Line: 18 | Recovered 2 calls inlined by the compiler ]]
	return not (LuaHttpClientPayloadSizeEventHundredthsPercentFastInt <= 0) and (LuaHttpClientPayloadSizeEventHundredthsPercentFastInt >= 10000 or math.random(1, 10000) <= LuaHttpClientPayloadSizeEventHundredthsPercentFastInt)
end

local Data = {
	eventName = "LuaHttpClient_RequestTimer",
	description = "Duration for lua-apps http-client HTTP requests, bucketed by analyticsKey",
	lastUpdated = { 26, 5, 29 },
	backends = { "Points", "EventIngest" },
	throttlingPercentage = LuaHttpClientRequestTimerEventHundredthsPercent
}
local Config = {
	eventName = "LuaHttpClient_RequestStatus",
	description = "Status code + final state for lua-apps http-client HTTP requests",
	lastUpdated = { 26, 5, 29 },
	backends = { "RobloxTelemetryCounter" }
}
local Config1 = {
	eventName = "LuaHttpClient_PayloadSize",
	description = "Response payload size for lua-apps http-client HTTP requests",
	lastUpdated = { 26, 5, 29 },
	backends = { "RobloxTelemetryStat" }
}
local Map = {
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

local function payloadSizeOf(Buf: string)
	if typeof(Buf) == "buffer" then
		return buffer.len(Buf)
	else
		return if typeof(Buf) == "string" then string.len(Buf) else nil
	end
end

local List = {
	"DurationInQueue", "DurationNameLookup", "DurationConnect",
	"DurationSSLHandshake", "DurationMakeRequest", "DurationReceiveResponse",
	"RoundTripTime"
}

return {
	defaultAnalytics = function(AnalyticsKey, Method, _, p1, DurationMs, Status)
		-- upvalues: List (copy), TelemetryService (copy), Data (copy), Config (copy), Map (copy), Config1 (copy), shouldSample (copy)
		local CustomFields = {
			analyticsKey = AnalyticsKey,
			method = Method,
			durationMs = DurationMs,
			status = Status
		}
		
		if p1 and p1.stats then
			for _, Value in List do
				local Stat: number = p1.stats[Value]
				
				if typeof(Stat) == "number" then
					CustomFields[Value] = Stat * 1000
				end
			end
			local WasRequestRetried = p1.stats.WasRequestRetried
			
			if typeof(WasRequestRetried) == "number" then
				CustomFields.WasRequestRetried = WasRequestRetried
			end
		end
		TelemetryService:LogEvent(Data, {
			customFields = CustomFields,
			standardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
		})
		local LuaHttpClientRequestStatusEventHundredthsPercentFastInt: number = game:GetFastInt("LuaHttpClientRequestStatusEventHundredthsPercent")
		
		if shouldSample(LuaHttpClientRequestStatusEventHundredthsPercentFastInt) then
			TelemetryService:LogCounter(Config, {
				customFields = {
					analyticsKey = AnalyticsKey,
					method = Method,
					status = Status,
					statusCode = p1 and p1.statusCode or "unknown",
					httpError = if p1 and p1.httpError then Map[p1.httpError] else nil
				}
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
			local LuaHttpClientPayloadSizeEventHundredthsPercentFastInt: number = game:GetFastInt("LuaHttpClientPayloadSizeEventHundredthsPercent")
			
			if shouldSample(LuaHttpClientPayloadSizeEventHundredthsPercentFastInt) then
				TelemetryService:LogStat(Config1, { customFields = { analyticsKey = AnalyticsKey } }, Length)
			end
		end
	end
}