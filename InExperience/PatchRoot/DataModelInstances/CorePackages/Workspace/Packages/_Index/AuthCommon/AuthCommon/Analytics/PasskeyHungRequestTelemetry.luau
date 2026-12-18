local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AuthCommon").Parent
local AuthAnalyticsModule = require(Parent.AuthAnalytics)
local TelemetryConfigs = AuthAnalyticsModule.TelemetryConfigs
local AuthOperationTimingFunction = AuthAnalyticsModule.Events.authOperationTiming
local CredentialsProtocolErrorCodes = require(Parent.CredentialsProtocol).CredentialsProtocolErrorCodes
local Default = require(Parent.LoggingProtocol).default
local v1 = nil

local function _(p1: number): number
	return (math.round(p1 * 1000))
end

local _ = function(p1: number): string
	return if p1 < 2 then "lt2s" elseif p1 < 10 then "2to10s" elseif p1 < 60 then "10to60s" else "gte60s"
end

local _ = function(Kind, Surface, EventContext, AfterCancel)
	return {
		replacedByTap = false,
		kind = Kind,
		surface = Surface,
		eventContext = EventContext,
		startedAt = os.clock(),
		afterCancel = AfterCancel
	}
end

local _ = function(Request)
	return if Request.kind == "tap" then if Request.afterCancel then "tapAfterCancel" else "tap" else Request.kind
end

local function getReplyResult(Input)
	-- upvalues: HttpService (copy), CredentialsProtocolErrorCodes (copy)
	local Data = HttpService:JSONDecode(Input)
	
	if typeof(Data) ~= "table" then
		return "answeredError", "EMPTY_REPLY"
	elseif Data.errorCode ~= nil then
		return "answeredError", CredentialsProtocolErrorCodes.GetCredentialsErrorCodes[tonumber(Data.errorCode) or -1] or "UNMAPPED"
	elseif Data.response == nil then
		return "answeredError", "EMPTY_REPLY"
	else
		return "answered", nil
	end
end

local function reportResult(Request, Result, p1)
	-- upvalues: v1 (ref), Default (copy), TelemetryConfigs (copy), AuthOperationTimingFunction (copy)
	if v1 == Request then
		v1 = nil
	end
	local TapAfterCancel = if Request.kind == "tap" then if Request.afterCancel then "tapAfterCancel" else "tap" else Request.kind
	Default:logRobloxTelemetryCounter(TelemetryConfigs.LoginPasskeyRequestResultConfig, 1, {
		request = TapAfterCancel,
		surface = Request.surface,
		result = Result,
		error = p1 or "none"
	})
	
	if Request.kind == "tap" or Result == "timeout" or Result == "cancelledByTap" then
		local PasskeyHungRequestName: string = `passkeyHungRequest.{TapAfterCancel}.{Request.surface}.{Result}`
		AuthOperationTimingFunction(Request.eventContext, math.round((os.clock() - Request.startedAt) * 1000), if p1 then `{PasskeyHungRequestName}.{p1}` else PasskeyHungRequestName)
	end
end

return {
	startMountRequest = function(p1, Surface, EventContext, p2)
		-- upvalues: reportResult (copy), v1 (ref)
		local config = {
			replacedByTap = false,
			afterCancel = false,
			kind = if p2 then "mountRetry" else "mount",
			surface = Surface,
			eventContext = EventContext,
			startedAt = os.clock()
		}
		
		if p1 then
			reportResult(config, "rejected")
			
			return nil
		else
			v1 = config
			
			return config
		end
	end,
	startTapRequest = function(AfterCancel, p1, EventContext)
		-- upvalues: v1 (ref), Default (copy), TelemetryConfigs (copy), AuthOperationTimingFunction (copy)
		if AfterCancel then
			local Request = v1
			local Cancelled: string = if p1 then "cancelled" else "blocked"
			local Kind = if Request then Request.kind else "other"
			local Elapsed = if Request then os.clock() - Request.startedAt else nil
			Default:logRobloxTelemetryCounter(TelemetryConfigs.LoginV2PasskeyTapInFlightRequestConfig, 1, {
				action = Cancelled,
				inFlight = Kind,
				age = if Elapsed then if Elapsed < 2 then "lt2s" elseif Elapsed < 10 then "2to10s" elseif Elapsed < 60 then "10to60s" else "gte60s" else "unknown"
			})
			AuthOperationTimingFunction(EventContext, if Elapsed then math.round(Elapsed * 1000) else -1, `passkeyHungRequest.tap.{Cancelled}.{Kind}`)
			
			if not p1 then
				return nil
			end
			if Request then
				Request.replacedByTap = true
			end
		end
		local config = {
			kind = "tap",
			surface = "loginV2",
			replacedByTap = false,
			eventContext = EventContext,
			startedAt = os.clock(),
			afterCancel = AfterCancel
		}
		v1 = config
		
		return config
	end,
	requestSettled = function(p1, p2)
		-- upvalues: reportResult (copy), getReplyResult (copy)
		if p2 == nil then
			reportResult(p1, if p1.replacedByTap then "cancelledByTap" else "timeout")
			
			return
		else
			reportResult(p1, getReplyResult(p2))
		end
	end
}