-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local AppStorageService = game:GetService("AppStorageService")
local FFlagFriendsCallingDebugTraceLuaModule = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local _ = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local _ = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local _ = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local GetLocalUserIdModule = require(FriendsCalling.Utils.getLocalUserId)
local Data = {
	eventName = "FriendsCallingDebugTrace",
	description = "Per-callId debug trace of LuaApp friends-calling actions, state, and failures.",
	backends = { "Points" },
	throttlingPercentage = game:DefineFastInt("FriendsCallingDebugTraceLuaThrottleHundredthsPercent", 0),
	lastUpdated = { 2026, 12, 1 }
}

local function encodeDetail(p1) --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	if p1 == nil or next(p1) == nil then
		return "{}"
	else
		local Success, Result = pcall(HttpService.JSONEncode, HttpService, p1)
		
		return if Success then Result else "{\"encodeError\":true}"
	end
end

local function getUserId()
	-- upvalues: GetLocalUserIdModule (copy)
	local Success, Result = pcall(GetLocalUserIdModule)
	
	return if Success and Result ~= nil then tostring(Result) else nil
end

local function getDeviceId()
	-- upvalues: AppStorageService (copy)
	local Success, Result = pcall(function()
		-- upvalues: AppStorageService (upval)
		return AppStorageService:GetItem("BrowserTrackerId")
	end)
	
	return if Success and typeof(Result) == "string" and Result ~= "" and Result ~= "-1" then Result else nil
end

local function sendDebugTrace(Surface, Event, Event_type, p1, p2)
	-- upvalues: HttpService (copy), GetLocalUserIdModule (copy), AppStorageService (copy), TelemetryService (copy), Data (copy), encodeDetail (copy)
	pcall(function()
		-- upvalues: Surface (copy), p1 (copy), Event (copy), Event_type (copy), p2 (copy), HttpService (upval), GetLocalUserIdModule (upval), AppStorageService (upval), TelemetryService (upval), Data (upval), encodeDetail (upval)
		local CustomFields = {
			source = "LuaApp",
			surface = Surface,
			callId = p1 or "",
			event = Event,
			event_type = Event_type
		}
		local Detail = encodeDetail(p2)
		CustomFields.detail = Detail
		local Success, Result = pcall(GetLocalUserIdModule)
		local Text = if Success and Result ~= nil then tostring(Result) else nil
		
		if Text ~= nil then
			CustomFields.userId = Text
		end
		local Success1, Result1 = pcall(function()
			-- upvalues: AppStorageService (upval)
			return AppStorageService:GetItem("BrowserTrackerId")
		end)
		local Result2 = if Success1 and typeof(Result1) == "string" and Result1 ~= "" and Result1 ~= "-1" then Result1 else nil
		
		if Result2 ~= nil then
			CustomFields.deviceId = Result2
		end
		TelemetryService:LogEvent(Data, {
			customFields = CustomFields,
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddOsInfo,
				Enum.TelemetryStandardizedField.AddSessionInfo
			}
		})
	end)
end

return function(Surface, Event, Event_type, p1, p2)
	-- upvalues: FFlagFriendsCallingDebugTraceLuaModule (copy), HttpService (copy), GetLocalUserIdModule (copy), AppStorageService (copy), TelemetryService (copy), Data (copy)
	if FFlagFriendsCallingDebugTraceLuaModule then
		pcall(function()
			-- upvalues: Surface (copy), p1 (copy), Event (copy), Event_type (copy), p2 (copy), HttpService (upval), GetLocalUserIdModule (upval), AppStorageService (upval), TelemetryService (upval), Data (upval)
			local CustomFields = {
				source = "LuaApp",
				surface = Surface,
				callId = p1 or "",
				event = Event,
				event_type = Event_type
			}
			local Detail = encodeDetail(p2)
			CustomFields.detail = Detail
			local Success, Result = pcall(GetLocalUserIdModule)
			local Text = if Success and Result ~= nil then tostring(Result) else nil
			
			if Text ~= nil then
				CustomFields.userId = Text
			end
			local Success1, Result1 = pcall(function()
				-- upvalues: AppStorageService (upval)
				return AppStorageService:GetItem("BrowserTrackerId")
			end)
			local Result2 = if Success1 and typeof(Result1) == "string" and Result1 ~= "" and Result1 ~= "-1" then Result1 else nil
			
			if Result2 ~= nil then
				CustomFields.deviceId = Result2
			end
			TelemetryService:LogEvent(Data, {
				customFields = CustomFields,
				standardizedFields = {
					Enum.TelemetryStandardizedField.AddOsInfo,
					Enum.TelemetryStandardizedField.AddSessionInfo
				}
			})
		end)
	end
end