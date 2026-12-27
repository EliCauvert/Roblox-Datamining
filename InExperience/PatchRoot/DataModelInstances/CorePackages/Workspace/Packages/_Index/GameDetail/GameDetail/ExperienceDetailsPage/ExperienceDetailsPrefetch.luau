local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DataStatus = require(Parent.DataHydration).DataStatus
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local BuildExperienceDetailsPageRequestModule = require(script.Parent.buildExperienceDetailsPageRequest)
local GetExperienceDetailsPageKeyModule = require(script.Parent.getExperienceDetailsPageKey)
local FFlagLuaAppEdpPrefetch = require(Parent.SharedFlags).FFlagLuaAppEdpPrefetch
local LuaAppEdpPrefetchIdleWaitSeconds = game:DefineFastInt("LuaAppEdpPrefetchIdleWaitSeconds", 15)
local config = {
	eventName = "EdpPrefetchOutlivedFetchTimeout",
	description = "A prefetched EDP response finished waiting for idle after the SDUI store's fetch timeout",
	throttlingPercentage = 10000,
	lastUpdated = { 26, 12, 2 },
	backends = { "EventIngest" }
}
local t = {}

local function _()
	-- upvalues: Players (copy), GetSduiApiStoreFunction (copy)
	local LocalPlayer = Players.LocalPlayer
	local GetAccountGenerationFunction = GetSduiApiStoreFunction().getAccountGeneration
	local UserId = if LocalPlayer == nil then nil else LocalPlayer.UserId
	
	if GetAccountGenerationFunction == nil then
		return UserId, nil
	else
		return UserId, (GetAccountGenerationFunction(false))
	end
end

return {
	prefetchExperienceDetailsPage = function(p1, p2)
		-- upvalues: FFlagLuaAppEdpPrefetch (copy), GetSduiApiStoreFunction (copy), GetExperienceDetailsPageKeyModule (copy), t (copy), SduiSharedUtilitiesModule (copy), AppPage (copy), BuildExperienceDetailsPageRequestModule (copy), UrlBuilder (copy), Players (copy), LuaAppEdpPrefetchIdleWaitSeconds (copy), RunService (copy), TelemetryService (copy), config (copy)
		if not FFlagLuaAppEdpPrefetch then
			return nil
		end
		local SduiApiStore = GetSduiApiStoreFunction()
		local ExperienceDetailsPageKeyModule = GetExperienceDetailsPageKeyModule(p1)
		
		if SduiApiStore.isInFlight(ExperienceDetailsPageKeyModule) then
			return nil
		end
		local _, Data2 = SduiApiStore.getData(ExperienceDetailsPageKeyModule)
		
		if not Data2 then
			return nil
		end
		local t1 = {}
		
		local function _(): boolean
			-- upvalues: t (upval), ExperienceDetailsPageKeyModule (copy), t1 (copy)
			return t[ExperienceDetailsPageKeyModule] == t1
		end
		
		local ExperienceDetailsPageRequestModule = BuildExperienceDetailsPageRequestModule(p1, (SduiSharedUtilitiesModule.SduiLoadTimer.createLoadTimer(AppPage.ExperienceDetail)))
		ExperienceDetailsPageRequestModule.url = UrlBuilder.addQueryString(ExperienceDetailsPageRequestModule.url, { prefetch = "true" })
		local ApiProto = ExperienceDetailsPageRequestModule.apiProto
		local ClockTime = os.clock()
		local LocalPlayer = Players.LocalPlayer
		local GetAccountGenerationFunction = GetSduiApiStoreFunction().getAccountGeneration
		local UserId = if LocalPlayer == nil then nil else LocalPlayer.UserId
		local AccountGeneration = if GetAccountGenerationFunction == nil then nil else GetAccountGenerationFunction(false)
		
		local _ = function()
			-- upvalues: Players (upval), GetSduiApiStoreFunction (upval), UserId (copy), AccountGeneration (copy)
			local LocalPlayer = Players.LocalPlayer
			local GetAccountGenerationFunction = GetSduiApiStoreFunction().getAccountGeneration
			local AccountGeneration1 = if GetAccountGenerationFunction == nil then nil else GetAccountGenerationFunction(false)
			
			if (if LocalPlayer == nil then nil else LocalPlayer.UserId) ~= UserId or AccountGeneration1 ~= AccountGeneration then
				error("EDP prefetch: the account changed while the response waited for idle")
			end
		end
		
		ExperienceDetailsPageRequestModule.apiProto = {
			decode = function(p3)
				-- upvalues: LuaAppEdpPrefetchIdleWaitSeconds (upval), p2 (copy), t (upval), ExperienceDetailsPageKeyModule (copy), t1 (copy), RunService (upval), ClockTime (copy), SduiSharedUtilitiesModule (upval), TelemetryService (upval), config (upval), Players (upval), GetSduiApiStoreFunction (upval), UserId (copy), AccountGeneration (copy), ApiProto (copy)
				local ClockTime1 = os.clock()
				local NewClockTime = ClockTime1 + LuaAppEdpPrefetchIdleWaitSeconds
				while p2 ~= nil and (t[ExperienceDetailsPageKeyModule] == t1 and not p2() and os.clock() < NewClockTime) do
					RunService.Heartbeat:Wait()
				end
				local ClockTime2 = os.clock()
				
				if SduiSharedUtilitiesModule.SduiRetryPolicy.getFetchTimeoutSec() < ClockTime2 - ClockTime then
					TelemetryService:LogEvent(config, {
						customFields = {
							requestSeconds = ClockTime1 - ClockTime,
							idleWaitSeconds = ClockTime2 - ClockTime1,
							reachedIdleWaitLimit = tostring(NewClockTime <= ClockTime2)
						},
						standardizedFields = { Enum.TelemetryStandardizedField.AddOsInfo }
					})
				end
				local LocalPlayer = Players.LocalPlayer
				local GetAccountGenerationFunction = GetSduiApiStoreFunction().getAccountGeneration
				local AccountGeneration1 = if GetAccountGenerationFunction == nil then nil else GetAccountGenerationFunction(false)
				
				if (if LocalPlayer == nil then nil else LocalPlayer.UserId) ~= UserId or AccountGeneration1 ~= AccountGeneration then
					error("EDP prefetch: the account changed while the response waited for idle")
				end
				local DecodeResult = ApiProto.decode(p3)
				
				if t[ExperienceDetailsPageKeyModule] == t1 then
					RunService.Heartbeat:Wait()
					local LocalPlayer1 = Players.LocalPlayer
					local GetAccountGenerationFunction1 = GetSduiApiStoreFunction().getAccountGeneration
					local AccountGeneration2 = if GetAccountGenerationFunction1 == nil then nil else GetAccountGenerationFunction1(false)
					
					if (if LocalPlayer1 == nil then nil else LocalPlayer1.UserId) ~= UserId or AccountGeneration2 ~= AccountGeneration then
						error("EDP prefetch: the account changed while the response waited for idle")
					end
				end
				return DecodeResult
			end,
			jsonDecode = ApiProto.jsonDecode
		}
		local IfNeeded = SduiApiStore.fetchIfNeeded(ExperienceDetailsPageRequestModule)
		
		if SduiApiStore.isInFlight(ExperienceDetailsPageKeyModule) then
			t[ExperienceDetailsPageKeyModule] = t1
		end
		return IfNeeded
	end,
	takePrefetchStatus = function(Key): string
		-- upvalues: t (copy), GetSduiApiStoreFunction (copy), DataStatus (copy)
		if t[Key] == nil then
			return "miss"
		end
		t[Key] = nil
		local SduiApiStore = GetSduiApiStoreFunction()
		
		if SduiApiStore.isInFlight(Key) then
			return "pending"
		else
			local Data, Data2 = SduiApiStore.getData(Key)
			
			return if Data.status(false) == DataStatus.Failed then "failed" elseif Data2 then "miss" else "hit"
		end
	end
}