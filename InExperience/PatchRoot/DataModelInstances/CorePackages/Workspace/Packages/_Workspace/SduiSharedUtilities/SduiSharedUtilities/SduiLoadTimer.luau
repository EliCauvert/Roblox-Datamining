-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiPageAnalyticsModule = require(SduiSharedUtilities.SduiPageAnalytics)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local FFlagLuaAppSduiStreamingFirstDataTiming = require(Parent.SharedFlags).FFlagLuaAppSduiStreamingFirstDataTiming

return {
	createLoadTimer = function(PageKey, Callback)
		-- upvalues: FFlagLuaAppSduiStreamingFirstDataTiming (copy), SduiPageAnalyticsModule (copy)
		local ClockTime = nil
		local ClockTime1 = nil
		local ClockTimes = {}
		local v1 = nil
		local Str = "NotStarted"
		local RequestStatus = nil
		local v2 = nil
		
		local function calculateDuration(Str, Str1) --[[ Line: 100 | Recovered 7 calls inlined by the compiler ]]
			-- upvalues: ClockTimes (copy)
			local ClockTime = ClockTimes[Str]
			local ClockTime1 = ClockTimes[Str1]
			
			return if ClockTime and ClockTime1 then (ClockTime1 - ClockTime) * 1000 else nil
		end
		
		local function finish()
			-- upvalues: Str (ref), ClockTime (ref), ClockTime1 (ref), FFlagLuaAppSduiStreamingFirstDataTiming (upval), ClockTimes (copy), v1 (ref), RequestStatus (ref), PageKey (copy), v2 (ref), Callback (copy), SduiPageAnalyticsModule (upval), calculateDuration (copy)
			if Str ~= "Running" or ClockTime == nil then return end
			Str = "Finished"
			ClockTime1 = os.clock()
			local ScaledClockTime = (ClockTime1 - ClockTime) * 1000
			local Smallest = nil
			
			if FFlagLuaAppSduiStreamingFirstDataTiming then
				local UiRequestQueued = calculateDuration("UiRequestQueued", "UiStreamChunkReceived")
				local UiRequestQueued1 = calculateDuration("UiRequestQueued", "UiResponseReceived")
				Smallest = if UiRequestQueued and UiRequestQueued1 then math.min(UiRequestQueued, UiRequestQueued1) else UiRequestQueued or UiRequestQueued1
			else
				Smallest = calculateDuration("UiRequestQueued", "UiResponseReceived")
			end
			local ResponseDecodeBegin = calculateDuration("ResponseDecodeBegin", "ResponseDecodeEnd")
			local ResponseDataUpdateBegin = calculateDuration("ResponseDataUpdateBegin", "ResponseDataUpdateEnd")
			local SduiTreeBuildBegin = calculateDuration("SduiTreeBuildBegin", "SduiTreeBuildEnd")
			local Data = {
				totalDurationMs = ScaledClockTime,
				uiRequestDurationMs = Smallest,
				responseDecodeDurationMs = ResponseDecodeBegin,
				sduiTreeBuildDurationMs = SduiTreeBuildBegin,
				dataUpdateDurationMs = ResponseDataUpdateBegin,
				netRoundTripTimeMs = v1 and (v1.RoundTripTime and v1.RoundTripTime * 1000),
				netDurationReceiveResponseMs = v1 and (v1.DurationReceiveResponse and v1.DurationReceiveResponse * 1000),
				requestStatus = RequestStatus,
				pageKey = PageKey,
				startSource = v2 or "unknown",
				clientHintsDurationMs = calculateDuration("SduiClientHintsBegin", "SduiClientHintsEnd")
			}
			
			if Callback then
				Callback(Data)
			else
				SduiPageAnalyticsModule.sendLoadTimerEvent(Data)
			end
		end
		
		local function logTimestamp(Key) --[[ Line: 174 | Recovered 15 calls inlined by the compiler ]]
			-- upvalues: ClockTimes (copy)
			ClockTimes[Key] = os.clock()
		end
		
		return {
			start = function(p1)
				-- upvalues: ClockTime (ref), Str (ref), v2 (ref)
				ClockTime = os.clock()
				Str = "Running"
				v2 = p1
			end,
			logUiRequestQueued = function()
				-- upvalues: Str (ref), ClockTime (ref), v2 (ref), ClockTimes (copy), logTimestamp (copy)
				if Str == "NotStarted" then
					ClockTime = os.clock()
					Str = "Running"
					v2 = "UiRequestQueued"
				end
				logTimestamp("UiRequestQueued")
			end,
			logUiRequestSent = function()
				-- upvalues: Str (ref), ClockTime (ref), v2 (ref), ClockTimes (copy), logTimestamp (copy)
				if Str == "NotStarted" then
					ClockTime = os.clock()
					Str = "Running"
					v2 = "UiRequestSent"
				end
				logTimestamp("UiRequestSent")
			end,
			logUiResponseReceived = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("UiResponseReceived")
			end,
			logUiStreamChunkReceived = function()
				-- upvalues: FFlagLuaAppSduiStreamingFirstDataTiming (upval), ClockTimes (copy), logTimestamp (copy)
				if not FFlagLuaAppSduiStreamingFirstDataTiming or ClockTimes.UiStreamChunkReceived == nil then
					logTimestamp("UiStreamChunkReceived")
				end
			end,
			logResponseDecodeBegin = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("ResponseDecodeBegin")
			end,
			logResponseDecodeEnd = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("ResponseDecodeEnd")
			end,
			logResponseDataUpdateBegin = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("ResponseDataUpdateBegin")
			end,
			logResponseDataUpdateEnd = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("ResponseDataUpdateEnd")
			end,
			logSduiTreeBuildBegin = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("SduiTreeBuildBegin")
			end,
			logSduiTreeBuildEnd = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("SduiTreeBuildEnd")
			end,
			logSduiClientHintsBegin = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("SduiClientHintsBegin")
			end,
			logSduiClientHintsEnd = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("SduiClientHintsEnd")
			end,
			logComponentMounted = function()
				-- upvalues: ClockTimes (copy), logTimestamp (copy)
				logTimestamp("SduiComponentMounted")
			end,
			logComponentReady = function()
				-- upvalues: ClockTimes (copy), Str (ref), finish (copy), logTimestamp (copy)
				logTimestamp("SduiComponentReady")
				
				if Str == "Running" then
					finish()
				end
			end,
			logRefreshComplete = function()
				-- upvalues: ClockTimes (copy), Str (ref), finish (copy), logTimestamp (copy)
				logTimestamp("RefreshComplete")
				
				if Str == "Running" then
					finish()
				end
			end,
			logNetRequestStats = function(p1)
				-- upvalues: v1 (ref)
				v1 = p1
			end,
			updateRequestStatus = function(p1)
				-- upvalues: RequestStatus (ref)
				RequestStatus = p1
			end,
			finish = finish
		}
	end
}