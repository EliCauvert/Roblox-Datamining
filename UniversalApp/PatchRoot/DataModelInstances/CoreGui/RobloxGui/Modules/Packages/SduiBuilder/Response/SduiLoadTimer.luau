local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiPageAnalyticsModule = require(SduiBuilder.Analytics.SduiPageAnalytics)

local function timerDetails(PageKey, Route, p1)
	local Milestones = p1.milestones
	
	local function _(p2, p3)
		-- upvalues: Milestones (copy)
		local Milestone = Milestones[p2]
		local Milestone1 = Milestones[p3]
		
		return if Milestone == nil or Milestone1 == nil then nil else (Milestone1 - Milestone) * 1000
	end
	
	local UiRequestQueued = Milestones.UiRequestQueued
	local UiStreamChunkReceived = Milestones.UiStreamChunkReceived
	local ScaledUiStreamChunkReceived = if UiRequestQueued == nil or UiStreamChunkReceived == nil then nil else (UiStreamChunkReceived - UiRequestQueued) * 1000
	local UiRequestQueued1 = Milestones.UiRequestQueued
	local UiResponseReceived = Milestones.UiResponseReceived
	local ScaledUiResponseReceived = if UiRequestQueued1 == nil or UiResponseReceived == nil then nil else (UiResponseReceived - UiRequestQueued1) * 1000
	local Smallest = if ScaledUiStreamChunkReceived and ScaledUiResponseReceived then math.min(ScaledUiStreamChunkReceived, ScaledUiResponseReceived) else ScaledUiStreamChunkReceived or ScaledUiResponseReceived
	local NetTiming = p1.values.netTiming
	local RoundTripSec = if NetTiming then NetTiming.roundTripSec else nil
	local ReceiveSec = if NetTiming then NetTiming.receiveSec else nil
	local ResponseDecodeBegin = Milestones.ResponseDecodeBegin
	local ResponseDecodeEnd = Milestones.ResponseDecodeEnd
	local ScaledResponseDecodeEnd = if ResponseDecodeBegin == nil or ResponseDecodeEnd == nil then nil else (ResponseDecodeEnd - ResponseDecodeBegin) * 1000
	local SduiTreeBuildBegin = Milestones.SduiTreeBuildBegin
	local SduiTreeBuildEnd = Milestones.SduiTreeBuildEnd
	local ScaledSduiTreeBuildEnd = if SduiTreeBuildBegin == nil or SduiTreeBuildEnd == nil then nil else (SduiTreeBuildEnd - SduiTreeBuildBegin) * 1000
	local ResponseDataUpdateBegin = Milestones.ResponseDataUpdateBegin
	local ResponseDataUpdateEnd = Milestones.ResponseDataUpdateEnd
	local ScaledResponseDataUpdateEnd = if ResponseDataUpdateBegin == nil or ResponseDataUpdateEnd == nil then nil else (ResponseDataUpdateEnd - ResponseDataUpdateBegin) * 1000
	local SduiClientHintsBegin = Milestones.SduiClientHintsBegin
	local SduiClientHintsEnd = Milestones.SduiClientHintsEnd
	
	return {
		totalDurationMs = (p1.endTime - p1.startTime) * 1000,
		uiRequestDurationMs = Smallest,
		responseDecodeDurationMs = ScaledResponseDecodeEnd,
		sduiTreeBuildDurationMs = ScaledSduiTreeBuildEnd,
		dataUpdateDurationMs = ScaledResponseDataUpdateEnd,
		netRoundTripTimeMs = if RoundTripSec then RoundTripSec * 1000 else nil,
		netDurationReceiveResponseMs = if ReceiveSec then ReceiveSec * 1000 else nil,
		requestStatus = p1.values.requestStatus,
		pageKey = PageKey,
		route = Route,
		startSource = p1.startSource,
		clientHintsDurationMs = if SduiClientHintsBegin == nil or SduiClientHintsEnd == nil then nil else (SduiClientHintsEnd - SduiClientHintsBegin) * 1000
	}
end

return {
	report = function(PageKey, Route, p1, Callback: (any) -> ())
		-- upvalues: timerDetails (copy), SduiPageAnalyticsModule (copy)
		local TimerDetailsResult = timerDetails(PageKey, Route, p1)
		
		if Callback then
			Callback(TimerDetailsResult)
			
			return
		else
			SduiPageAnalyticsModule.sendLoadTimerEvent(TimerDetailsResult)
		end
	end,
	SduiRequestStatus = table.freeze({
		FailedToLoad = "FailedToLoad",
		LoadedFromCache = "LoadedFromCache",
		LoadedFromNetwork = "LoadedFromNetwork"
	})
}