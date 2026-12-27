local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local AppStorageService = game:GetService("AppStorageService")
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local _ = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local _ = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local _ = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local GetLocalUserIdModule = require(FriendsCalling.Utils.getLocalUserId)
local config = {
	eventName = "FriendsCallingDebugTrace",
	description = "Per-callId debug trace of LuaApp friends-calling actions, state, and failures.",
	backends = { "Points" },
	throttlingPercentage = game:DefineFastInt("FriendsCallingDebugTraceLuaThrottleHundredthsPercent", 0),
	lastUpdated = { 2026, 12, 1 }
}

local function _(p1)
	-- upvalues: HttpService (copy)
	if p1 == nil or next(p1) == nil then
		return "{}"
	else
		local Success, Result = pcall(HttpService.JSONEncode, HttpService, p1)
		
		return if Success then Result else "{\"encodeError\":true}"
	end
end

local _ = function()
	-- upvalues: GetLocalUserIdModule (copy)
	local Success, Result = pcall(GetLocalUserIdModule)
	
	return if Success and Result ~= nil then tostring(Result) else nil
end

local _ = function()
	-- upvalues: AppStorageService (copy)
	local Success, Result = pcall(function()
		-- upvalues: AppStorageService (upval)
		return AppStorageService:GetItem("BrowserTrackerId")
	end)
	
	return if Success and typeof(Result) == "string" and Result ~= "" and Result ~= "-1" then Result else nil
end

local _ = function(Surface, Event, Event_type, p1, p2)
	-- upvalues: HttpService (copy), GetLocalUserIdModule (copy), AppStorageService (copy), TelemetryService (copy), config (copy)
	pcall(function()
		-- upvalues: Surface (copy), p1 (copy), Event (copy), Event_type (copy), p2 (copy), HttpService (upval), GetLocalUserIdModule (upval), AppStorageService (upval), TelemetryService (upval), config (upval)
		local CustomFields = {
			source = "LuaApp",
			surface = Surface,
			callId = p1 or "",
			event = Event,
			event_type = Event_type
		}
		local EncodeErrorTrue = nil
		
		if p2 == nil or next(p2) == nil then
			EncodeErrorTrue = "{}"
		else
			local Success, Result = pcall(HttpService.JSONEncode, HttpService, p2)
			EncodeErrorTrue = if Success then Result else "{\"encodeError\":true}"
		end
		CustomFields.detail = EncodeErrorTrue
		local Success1, Result1 = pcall(GetLocalUserIdModule)
		local Text = if Success1 and Result1 ~= nil then tostring(Result1) else nil
		
		if Text ~= nil then
			CustomFields.userId = Text
		end
		local Success2, Result2 = pcall(function()
			-- upvalues: AppStorageService (upval)
			return AppStorageService:GetItem("BrowserTrackerId")
		end)
		local Result3 = if Success2 and typeof(Result2) == "string" and Result2 ~= "" and Result2 ~= "-1" then Result2 else nil
		
		if Result3 ~= nil then
			CustomFields.deviceId = Result3
		end
		TelemetryService:LogEvent(config, {
			customFields = CustomFields,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddOsInfo,
				Enum.TelemetryStandardizedField.AddSessionInfo
			}
		})
	end)
end

return function(Surface, Event, Event_type, p1, p2)
	-- upvalues: FFlagFriendsCallingDebugTraceLuaModule (copy), HttpService (copy), GetLocalUserIdModule (copy), AppStorageService (copy), TelemetryService (copy), config (copy)
	if FFlagFriendsCallingDebugTraceLuaModule then
		pcall(function()
			-- upvalues: Surface (copy), p1 (copy), Event (copy), Event_type (copy), p2 (copy), HttpService (upval), GetLocalUserIdModule (upval), AppStorageService (upval), TelemetryService (upval), config (upval)
			local CustomFields = {
				source = "LuaApp",
				surface = Surface,
				callId = p1 or "",
				event = Event,
				event_type = Event_type
			}
			local EncodeErrorTrue = nil
			
			if p2 == nil or next(p2) == nil then
				EncodeErrorTrue = "{}"
			else
				local Success, Result = pcall(HttpService.JSONEncode, HttpService, p2)
				EncodeErrorTrue = if Success then Result else "{\"encodeError\":true}"
			end
			CustomFields.detail = EncodeErrorTrue
			local Success1, Result1 = pcall(GetLocalUserIdModule)
			local Text = if Success1 and Result1 ~= nil then tostring(Result1) else nil
			
			if Text ~= nil then
				CustomFields.userId = Text
			end
			local Success2, Result2 = pcall(function()
				-- upvalues: AppStorageService (upval)
				return AppStorageService:GetItem("BrowserTrackerId")
			end)
			local Result3 = if Success2 and typeof(Result2) == "string" and Result2 ~= "" and Result2 ~= "-1" then Result2 else nil
			
			if Result3 ~= nil then
				CustomFields.deviceId = Result3
			end
			TelemetryService:LogEvent(config, {
				customFields = CustomFields,
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddOsInfo,
					Enum.TelemetryStandardizedField.AddSessionInfo
				}
			})
		end)
	end
end