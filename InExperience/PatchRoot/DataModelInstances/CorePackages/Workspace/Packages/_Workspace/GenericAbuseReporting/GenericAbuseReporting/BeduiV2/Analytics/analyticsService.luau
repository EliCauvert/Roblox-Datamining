-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.1ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local HttpService = game:GetService("HttpService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local DashModule = require(Parent.Dash)
local FFlagAbuseReportImproveErrorEventsModule = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)
local TelemetryEventType = {
	ReportStarted = "OpenDialog",
	ReportAbandoned = "EarlyClose",
	ReportCompleted = "Close",
	Submit = "Submit",
	SubmitSuccess = "SubmitSuccess",
	SubmitFail = "SubmitFail",
	BackAction = "BackAction",
	NodeDone = "NodeDone",
	SelectItem = "SelectItem",
	IsUserBlockAvailable = "IsUserBlockAvailable",
	IsUserMuteAvailable = "IsUserMuteAvailable",
	DidBlockUser = "DidBlockUser",
	DidUnblockUser = "DidUnblockUser",
	DidMuteUser = "DidMuteUser",
	HelplineShown = "HelplineShown",
	HelplineOpened = "HelplineOpened",
	LinkOpened = "LinkOpened",
	Error = "Error",
	CommentInput = "CommentInput",
	TextChannelSwitch = "TextChannelSwitch",
	EmptyState = "EmptyState",
	SceneCaptureResult = "SceneCaptureResult",
	ConfigLoaded = "ConfigLoaded"
}
local LinkOpenedSource = { Footer = "footer", NextAction = "next_action" }
local SubmitSource = { Flow = "flow", SceneSelection = "sceneSelection" }
local List = { "errorMessage", "message", "error" }

local function getBoundedUtf8String(p1, p2: number)
	local Text = tostring(p1)
	
	return if utf8.len(Text) == nil then nil elseif #Text <= p2 then Text else string.sub(Text, 1, utf8.offset(Text, 0, p2 + 1) - 1)
end

local function setBoundedMetadata(Error_metadata, Key, Body) --[[ Line: 109 | Recovered 9 calls inlined by the compiler ]]
	if Body ~= nil then
		local Text = tostring(Body)
		local Text1 = if utf8.len(Text) == nil then nil elseif #Text <= 1000 then Text else string.sub(Text, 1, utf8.offset(Text, 0, 1001) - 1)
		
		if Text1 ~= nil then
			Error_metadata[Key] = Text1
		end
	end
end

local function getFallbackErrorMessage(p1)
	-- upvalues: List (copy)
	if type(p1) ~= "table" then
		return nil
	end
	local v1 = nil
	for _, Value in List do
		v1 = p1[Value]
		
		if type(v1) == "string" then
			return v1
		end
	end
	return nil
end

local function getHeader(List, Text: string)
	if type(List) ~= "table" then
		return nil
	end
	local Lowered = string.lower(Text)
	
	for i, Value in List do
		if type(i) == "string" and string.lower(i) == Lowered then
			return Value
		end
	end
	return nil
end

local function setBoundedNumericHeaderMetadata(Error_metadata, Key, Headers, Str) --[[ Line: 146 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: getHeader (copy)
	local Number: number? = tonumber((getHeader(Headers, Str)))
	
	if Number and Number ~= nil then
		local Text = tostring(Number)
		local Text1 = if utf8.len(Text) == nil then nil elseif #Text <= 1000 then Text else string.sub(Text, 1, utf8.offset(Text, 0, 1001) - 1)
		
		if Text1 ~= nil then
			Error_metadata[Key] = Text1
		end
	end
end

local function formatErrorDetailForAnalytics(p2, p3, p4)
	-- upvalues: getHeader (copy), List (copy), DashModule (copy), setBoundedMetadata (copy), setBoundedNumericHeaderMetadata (copy)
	local v2 = if type(p3) == "string" then p3 else nil
	local Error_metadata = {}
	
	if type(p3) == "table" then
		local StatusCode = p3.StatusCode
		setBoundedMetadata(Error_metadata, "status_code", StatusCode)
		local HttpError = p3.HttpError
		setBoundedMetadata(Error_metadata, "http_error", HttpError)
		local IsCached = p3.IsCached
		setBoundedMetadata(Error_metadata, "is_cached", IsCached)
		local IsPrefetch = p3.IsPrefetch
		setBoundedMetadata(Error_metadata, "is_prefetch", IsPrefetch)
		if p3.isJSONValid == false then
			Error_metadata.reason = "invalid_json"
		end
		local Stats = p3.Stats
		
		if type(Stats) == "table" then
			local Number: number? = tonumber(Stats.RoundTripTime)
			
			if Number then
				local ScaledNumber = Number * 1000
				setBoundedMetadata(Error_metadata, "round_trip_milliseconds", ScaledNumber)
			end
			local WasRequestRetried = Stats.WasRequestRetried
			setBoundedMetadata(Error_metadata, "was_request_retried", WasRequestRetried)
		end
		setBoundedNumericHeaderMetadata(Error_metadata, "retry_after_seconds", p3.Headers, "Retry-After")
		setBoundedNumericHeaderMetadata(Error_metadata, "upstream_service_time_milliseconds", p3.Headers, "x-envoy-upstream-service-time")
		if next(Error_metadata) == nil then
			if type(p3) == "table" then
				v2 = nil
				local v3 = nil
				
				for _, Value in List do
					v3 = p3[Value]
					
					if type(v3) == "string" then
						v2 = v3
						break
					end
				end
			else
				v2 = nil
			end
			Error_metadata.reason = "unknown"
		end
		if type(p3.Body) == "string" then
			local CountBody = #p3.Body
			setBoundedMetadata(Error_metadata, "body_size_bytes", CountBody)
		end
		if p4 and p4.includeResponseBody and p3.Body ~= nil then
			local Body = if type(p3.Body) == "string" then p3.Body else DashModule.pretty(p3.Body, { depth = 10 })
			setBoundedMetadata(Error_metadata, "response_body", Body)
		end
	end
	if next(Error_metadata) == nil then
		Error_metadata.reason = "unknown"
	end
	setBoundedMetadata(Error_metadata, "runtime_message", v2)
	local Text = tostring(p2)
	
	return {
		error_message = (if utf8.len(Text) == nil then nil elseif #Text <= 1000 then Text else string.sub(Text, 1, utf8.offset(Text, 0, 1001) - 1)) or "Unknown error",
		error_metadata = Error_metadata
	}
end

local function isArray(List): boolean --[[ Line: 248 | Recovered 1 call inlined by the compiler ]]
	local Count = 0
	
	for _ in List do
		Count += 1
	end
	return Count == #List and Count > 0
end

local function flattenForTelemetry(JoinResult)
	-- upvalues: isArray (copy)
	local T = {}
	
	for i, Value in JoinResult do
		if type(Value) ~= "table" then
			T[i] = tostring(Value)
			continue
		end
		if isArray(Value) then
			local List = {}
			
			for _, Value1 in Value do
				table.insert(List, (tostring(Value1)))
			end
			T[i] = "[" .. table.concat(List, ", ") .. "]"
		else
			for i1, Value1 in Value do
				T[tostring(i1)] = tostring(Value1)
			end
		end
	end
	return T
end

local Data = {
	eventName = "DynamicAbuseReportEventV2",
	description = "Event to track dynamic abuse report v2",
	links = "https://github.rbx.com/Roblox/proto-schemas/pull/13201",
	lastUpdated = { 2026, 9, 10 },
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("DynamicAbuseReportV2ThrottleHundredthsPercent", 0)
}

local function getCoreScriptVersion() --[[ Line: 303 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: RunService (copy)
	if game:GetEngineFeature("CoreScriptVersionEnabled") then
		local Success, Result = pcall(function()
			-- upvalues: RunService (upval)
			return RunService:GetCoreScriptVersion()
		end)
		
		return if Success then Result else nil
	else
		return nil
	end
end


local CoreScriptVersion = getCoreScriptVersion()
return {
	sendAnalyticsEvent = function(p5, p6)
		-- upvalues: LocalPlayer (copy), CoreScriptVersion (copy), flattenForTelemetry (copy), DashModule (copy), FFlagAbuseReportImproveErrorEventsModule (copy), HttpService (copy), TelemetryService (copy), Data (copy)
		local FlattenForTelemetryResult = flattenForTelemetry(DashModule.join(p5, p6, {
			user_id = LocalPlayer and LocalPlayer.UserId or nil,
			client_version = CoreScriptVersion
		}))
		
		if FFlagAbuseReportImproveErrorEventsModule and p6.sub_event_type == "Error" and p6.error_detail.error_metadata ~= nil then
			local Success, Result = pcall(HttpService.JSONEncode, HttpService, p6.error_detail.error_metadata)
			
			if Success and type(Result) == "string" then
				FlattenForTelemetryResult.error_metadata = Result
			else
				FlattenForTelemetryResult = DashModule.omit(FlattenForTelemetryResult, { "error_metadata" })
			end
		end
		TelemetryService:LogEvent(Data, {
			customFields = FlattenForTelemetryResult,
			eventContext = p5.abuse_vector
		})
	end,
	TelemetryEventType = TelemetryEventType,
	LinkOpenedSource = LinkOpenedSource,
	SubmitSource = SubmitSource,
	formatErrorDetailForAnalytics = formatErrorDetailForAnalytics
}