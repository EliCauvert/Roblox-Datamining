-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.4ms ]]

local CircularBufferModule = require(script.Parent.Parent.Parent.CircularBuffer)
local SignalModule = require(script.Parent.Parent.Parent.Signal)
local VoiceDebugFieldMetaModule = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugSourceModule = require(script.Parent.VoiceDebugSource)
local VoiceChatService = game:GetService("VoiceChatService")
local Number: number = tonumber(settings():GetFVariable("NewDevConsoleMaxGraphCount")) or 60
local Default = require(game:GetService("CorePackages").Workspace.Packages.CrossExperienceVoice).CrossExperienceVoiceManager.default
local InExperience = VoiceDebugSourceModule.InExperience
local Party = VoiceDebugSourceModule.Party
local GetFFlagVoiceDebugConsoleV2Module = require(script.Parent.GetFFlagVoiceDebugConsoleV2)

local function parseCodecFromSdp(Text: string): string?
	if not Text or Text == "" then
		return nil
	end
	local _, Match2, Match3, Match4 = string.match(Text, "a=rtpmap:(%d+) (%a+)/(%d+)/(%d+)")
	
	if Match2 and Match3 and Match4 then
		return string.format("%s/%s/%s", Match2, Match3, Match4)
	else
		return nil
	end
end

local function computeBitrateKbps(IncomingBytes, Bytes, A: number) --[[ Line: 142 | Recovered 1 call inlined by the compiler ]]
	return if type(IncomingBytes) == "number" and type(Bytes) == "number" and type(A) == "number" and not (A <= 0) then if IncomingBytes < Bytes then nil else (IncomingBytes - Bytes) * 8 / A / 1000 else nil
end

local function computeIntervalBitrateKbps(IncomingBytes: number, A: number) --[[ Line: 165 | Recovered 4 calls inlined by the compiler ]]
	return if type(IncomingBytes) == "number" and type(A) == "number" and not (A <= 0) then IncomingBytes * 8 / A / 1000 else nil
end

local function computeSubscriptionBitrates(Subscriptions, PrevPartySubscriptionBytesBySsrc, A: number)
	-- upvalues: computeBitrateKbps (copy)
	local T = {}
	
	for i, Subscription in Subscriptions do
		local AudioSsrc: number = Subscription.audioSsrc
		
		if type(AudioSsrc) == "number" and AudioSsrc == AudioSsrc and AudioSsrc % 1 == 0 then
			T[AudioSsrc] = true
			local PrevPartySubscriptionBytesBySsrcEntry = PrevPartySubscriptionBytesBySsrc[AudioSsrc]
			local IncomingBytes = Subscription.incomingBytes
			local Bytes = PrevPartySubscriptionBytesBySsrcEntry ~= nil and PrevPartySubscriptionBytesBySsrcEntry.userId == Subscription.userId and PrevPartySubscriptionBytesBySsrcEntry.bytes or nil
			Subscription.incomingBitrateKbps = computeBitrateKbps(IncomingBytes, Bytes, A)
			PrevPartySubscriptionBytesBySsrc[AudioSsrc] = {
				userId = Subscription.userId,
				bytes = Subscription.incomingBytes
			}
		end
	end
	for i in PrevPartySubscriptionBytesBySsrc do
		if not T[i] then
			PrevPartySubscriptionBytesBySsrc[i] = nil
		end
	end
end

local function countActiveIncomingStreams(Subscriptions): number
	local Count = 0
	
	for _, Subscription in Subscriptions do
		if type(Subscription.incomingBitrateKbps) == "number" and Subscription.incomingBitrateKbps > 0 then
			Count += 1
		end
	end
	return Count
end

local function computeLossPercent(IncomingPackets, IncomingPacketsLost) --[[ Line: 219 | Recovered 2 calls inlined by the compiler ]]
	if type(IncomingPackets) == "number" and type(IncomingPacketsLost) == "number" then
		local NewIncomingPackets = IncomingPackets + IncomingPacketsLost
		
		return if NewIncomingPackets <= 0 then nil else IncomingPacketsLost / NewIncomingPackets * 100
	else
		return nil
	end
end

local function computeOutgoingLossPercent(OutgoingPackets: number, OutgoingPacketsLost) --[[ Line: 230 | Recovered 2 calls inlined by the compiler ]]
	return if type(OutgoingPackets) == "number" and type(OutgoingPacketsLost) == "number" and not (OutgoingPackets <= 0) then math.min(OutgoingPacketsLost / OutgoingPackets * 100, 100) else nil
end

local function computeIntervalJitterBufferDelayMs(JitterBufferDelayMs: number, JitterBufferEmittedCount: number) --[[ Line: 237 | Recovered 2 calls inlined by the compiler ]]
	return if type(JitterBufferDelayMs) == "number" and type(JitterBufferEmittedCount) == "number" and not (JitterBufferEmittedCount <= 0) then JitterBufferDelayMs * 1000 / JitterBufferEmittedCount else nil
end

local function nativeSecondsToWallClockSeconds(TimestampSeconds, p1, p2) --[[ Line: 244 | Recovered 1 call inlined by the compiler ]]
	return p2 + (TimestampSeconds - p1)
end

local function formatWallClockTime(p1): string --[[ Line: 248 | Recovered 1 call inlined by the compiler ]]
	return (os.date("%H:%M:%S", p1))
end

local function decorateOperationEntries(Operations, NativeNowSeconds, Timestamp)
	-- upvalues: formatWallClockTime (copy), nativeSecondsToWallClockSeconds (copy)
	local Buffer = table.create(#Operations)
	
	for i, Operation in Operations do
		Buffer[i] = {
			name = Operation.name,
			operationType = Operation.operationType,
			timestampSeconds = Operation.timestampSeconds,
			timestampText = if Operation.timestampSeconds then formatWallClockTime(nativeSecondsToWallClockSeconds(Operation.timestampSeconds, NativeNowSeconds, Timestamp)) else nil
		}
	end
	return Buffer
end

local function decorateRemoteOperationsPayload(LastVoiceChatRemoteOperationsResult)
	-- upvalues: decorateOperationEntries (copy)
	local Timestamp = os.time()
	local NativeNowSeconds = LastVoiceChatRemoteOperationsResult.nativeNowSeconds or 0
	
	return {
		sent = decorateOperationEntries(LastVoiceChatRemoteOperationsResult.sent or {}, NativeNowSeconds, Timestamp),
		received = decorateOperationEntries(LastVoiceChatRemoteOperationsResult.received or {}, NativeNowSeconds, Timestamp),
		operations = decorateOperationEntries(LastVoiceChatRemoteOperationsResult.operations or {}, NativeNowSeconds, Timestamp),
		nativeNowSeconds = LastVoiceChatRemoteOperationsResult.nativeNowSeconds,
		sentCaptureEnabled = LastVoiceChatRemoteOperationsResult.sentCaptureEnabled == true,
		receivedCaptureEnabled = LastVoiceChatRemoteOperationsResult.receivedCaptureEnabled == true,
		opQueueCaptureEnabled = LastVoiceChatRemoteOperationsResult.opQueueCaptureEnabled == true
	}
end

local Module = {}
Module.__index = Module
Module.PARTY_STATS_POLL_INTERVAL_SECONDS = 30

function Module.new()
	-- upvalues: Module (copy), SignalModule (copy), InExperience (copy)
	local T = {}
	setmetatable(T, Module)
	T._statsUpdated = SignalModule.new()
	T._statsData = {}
	T._series = {}
	T._connectivityData = {}
	T._subscriptionsData = {}
	T._remoteOperationsData = {}
	T._prevSubscriptionBytesBySsrc = {}
	T._isRunning = false
	T._statsListenerConnection = nil
	T._source = InExperience
	T._partyStatsData = {}
	T._partySeries = {}
	T._partyConnectivityData = {}
	T._partySubscriptionsData = {}
	T._partyRemoteOperationsData = {}
	T._isPartyActive = false
	T._partyPollTask = nil
	T._partyPollGeneration = 0
	T._prevPartySubscriptionBytesBySsrc = {}
	T._prevBytesClock = nil
	
	return T
end

function Module:Signal()
	return self._statsUpdated
end

function Module.getCurrentData(p1)
	-- upvalues: Party (copy)
	return if p1._source == Party then p1._partyStatsData else p1._statsData
end

function Module.getSeries(p1)
	-- upvalues: Party (copy)
	return if p1._source == Party then p1._partySeries else p1._series
end

function Module.getSeriesSnapshot(p1)
	local T = {}
	
	for i, Sery in p1:getSeries() do
		T[i] = {
			max = Sery.max,
			min = Sery.min,
			dataSet = Sery.dataSet:clone()
		}
	end
	return T
end

function Module:isRunning()
	return self._isRunning
end

function Module.getConnectivity(p2)
	-- upvalues: Party (copy)
	return if p2._source == Party then p2._partyConnectivityData else p2._connectivityData
end

function Module:getSource()
	return self._source
end

function Module:isPartyVoiceActive()
	return self._isPartyActive
end

function Module:setSource(_source)
	if self._source ~= _source then
		self._source = _source
		self._statsUpdated:Fire(self:getCurrentData())
	end
end

function Module.getSubscriptions(p2)
	-- upvalues: Party (copy)
	return if p2._source == Party then p2._partySubscriptionsData.subscriptions or {} else p2._subscriptionsData.subscriptions or {}
end

function Module.getRemoteOperations(p2)
	-- upvalues: Party (copy)
	return if p2._source == Party then p2._partyRemoteOperationsData else p2._remoteOperationsData
end

function Module:_updateSeriesValueInto(PartySeries, Key, Value, Time)
	-- upvalues: CircularBufferModule (copy), Number (copy)
	if not PartySeries[Key] then
		local NewCircularBuffer = CircularBufferModule.new(Number)
		NewCircularBuffer:push_back({ value = Value, time = Time })
		PartySeries[Key] = { max = Value, min = Value, dataSet = NewCircularBuffer }
		
		return
	end
	local PartySery = PartySeries[Key]
	local Max = PartySery.max
	local Min = PartySery.min
	local Push_backResult = PartySery.dataSet:push_back({ value = Value, time = Time })
	
	if Push_backResult and (Max == Push_backResult.value or Min == Push_backResult.value) then
		local IteratorResult = PartySery.dataSet:iterator()
		local Key1 = IteratorResult:next()
		local Value1 = Key1 and Key1.value
		local Value2 = Key1 and Key1.value
		while Key1 do
			Value1 = Key1.value < Value1 and Value1 or Key1.value
			Value2 = Value2 < Key1.value and Value2 or Key1.value
			Key1 = IteratorResult:next()
		end
		if Max == Push_backResult.value then
			Max = Value1
		end
		if Min == Push_backResult.value then
			Min = Value2
		end
	end
	PartySery.max = Max < Value and Value or Max
	PartySery.min = Min < Value and Min or Value
end

function Module:_updateSeriesValue(p2, p3, Time)
	self:_updateSeriesValueInto(self._series, p2, p3, Time)
end

function Module:start()
	-- upvalues: VoiceChatService (copy), GetFFlagVoiceDebugConsoleV2Module (copy), decorateRemoteOperationsPayload (copy), computeSubscriptionBitrates (copy), countActiveIncomingStreams (copy), VoiceDebugFieldMetaModule (copy), InExperience (copy), computeLossPercent (copy), computeIntervalBitrateKbps (copy), computeOutgoingLossPercent (copy), computeIntervalJitterBufferDelayMs (copy)
	if VoiceChatService and not self._statsListenerConnection then
		self._statsListenerConnection = VoiceChatService.VoiceChatStatsCollected:Connect(function()
			-- upvalues: self (copy), VoiceChatService (upval), GetFFlagVoiceDebugConsoleV2Module (upval), decorateRemoteOperationsPayload (upval), computeSubscriptionBitrates (upval), countActiveIncomingStreams (upval), VoiceDebugFieldMetaModule (upval), InExperience (upval), computeLossPercent (upval), computeIntervalBitrateKbps (upval), computeOutgoingLossPercent (upval), computeIntervalJitterBufferDelayMs (upval)
			self._statsData = VoiceChatService:lastVoiceChatStats()
			self._connectivityData = VoiceChatService:lastVoiceChatConnectivity()
			self._subscriptionsData = VoiceChatService:lastVoiceChatSubscriptions() or {}
			local LastVoiceChatRemoteOperationsResult = VoiceChatService:lastVoiceChatRemoteOperations() or {}
			local Timestamp = os.time()
			
			if GetFFlagVoiceDebugConsoleV2Module() then
				if LastVoiceChatRemoteOperationsResult.nativeNowSeconds then
					self._remoteOperationsData = decorateRemoteOperationsPayload(LastVoiceChatRemoteOperationsResult)
				else
					self._remoteOperationsData = {}
				end
				local ClockTime = os.clock()
				local PrevBytesClock = self._prevBytesClock
				
				if PrevBytesClock and ClockTime - PrevBytesClock > 180 then
					self._series = {}
					self._prevSubscriptionBytesBySsrc = {}
					PrevBytesClock = nil
				end
				local ClockTimeDelta = if PrevBytesClock then ClockTime - PrevBytesClock else nil
				local IncomingBytes: number = self._statsData.incomingBytes
				self._statsData.incomingBitrateKbps = computeIntervalBitrateKbps(IncomingBytes, ClockTimeDelta)
				local OutgoingBytes: number = self._statsData.outgoingBytes
				self._statsData.outgoingBitrateKbps = computeIntervalBitrateKbps(OutgoingBytes, ClockTimeDelta)
				self._prevBytesClock = ClockTime
				local StatsData = self._statsData
				local SdpPublishOffer: string = self._connectivityData.sdpPublishOffer
				local Formatted = nil
				
				if SdpPublishOffer and SdpPublishOffer ~= "" then
					local _, Match2, Match3, Match4 = string.match(SdpPublishOffer, "a=rtpmap:(%d+) (%a+)/(%d+)/(%d+)")
					Formatted = if Match2 and Match3 and Match4 then string.format("%s/%s/%s", Match2, Match3, Match4) else nil
				else
					Formatted = nil
				end
				StatsData.outgoingCodec = Formatted
				local StatsData1 = self._statsData
				local IncomingPackets = self._statsData.incomingPackets
				local IncomingPacketsLost = self._statsData.incomingPacketsLost
				local LossPercent = computeLossPercent(IncomingPackets, IncomingPacketsLost)
				StatsData1.incomingLossPercent = LossPercent
				local OutgoingPackets: number = self._statsData.outgoingPackets
				local OutgoingPacketsLost = self._statsData.outgoingPacketsLost
				self._statsData.outgoingLossPercent = computeOutgoingLossPercent(OutgoingPackets, OutgoingPacketsLost)
				local JitterBufferDelayMs: number = self._statsData.jitterBufferDelayMs
				local JitterBufferEmittedCount: number = self._statsData.jitterBufferEmittedCount
				self._statsData.jitterBufferDelayMs = computeIntervalJitterBufferDelayMs(JitterBufferDelayMs, JitterBufferEmittedCount)
				computeSubscriptionBitrates(self._subscriptionsData.subscriptions or {}, self._prevSubscriptionBytesBySsrc, ClockTimeDelta)
				
				if ClockTimeDelta then
					self._statsData.incomingStreams = countActiveIncomingStreams(self._subscriptionsData.subscriptions or {})
				end
			end
			for i, Value in self._statsData do
				local VoiceDebugFieldMetaModuleEntry = VoiceDebugFieldMetaModule[i]
				
				if VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.plottable and type(Value) == "number" then
					self:_updateSeriesValue(i, Value, Timestamp)
				end
			end
			if self._source == InExperience then
				self._statsUpdated:Fire(self._statsData)
			end
		end)
		self._isRunning = true
		
		if GetFFlagVoiceDebugConsoleV2Module() then
			self:_startPartyPipeline()
		end
	end
end

function Module:_correctPartyJitterBufferDelay()
	-- upvalues: computeIntervalJitterBufferDelayMs (copy)
	local JitterBufferDelayMs: number = self._partyStatsData.jitterBufferDelayMs
	local JitterBufferEmittedCount: number = self._partyStatsData.jitterBufferEmittedCount
	self._partyStatsData.jitterBufferDelayMs = computeIntervalJitterBufferDelayMs(JitterBufferDelayMs, JitterBufferEmittedCount)
end

function Module:_correctPartyAggregateStats(p2: number)
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy), computeLossPercent (copy), computeIntervalBitrateKbps (copy), computeOutgoingLossPercent (copy)
	if not GetFFlagVoiceDebugConsoleV2Module() then return end
	local IncomingBytes: number = self._partyStatsData.incomingBytes
	self._partyStatsData.incomingBitrateKbps = computeIntervalBitrateKbps(IncomingBytes, p2)
	local OutgoingBytes: number = self._partyStatsData.outgoingBytes
	self._partyStatsData.outgoingBitrateKbps = computeIntervalBitrateKbps(OutgoingBytes, p2)
	local PartyStatsData = self._partyStatsData
	local SdpPublishOffer: string = self._partyConnectivityData.sdpPublishOffer
	local Formatted = nil
	
	if SdpPublishOffer and SdpPublishOffer ~= "" then
		local _, Match2, Match3, Match4 = string.match(SdpPublishOffer, "a=rtpmap:(%d+) (%a+)/(%d+)/(%d+)")
		Formatted = if Match2 and Match3 and Match4 then string.format("%s/%s/%s", Match2, Match3, Match4) else nil
	else
		Formatted = nil
	end
	PartyStatsData.outgoingCodec = Formatted
	local PartyStatsData1 = self._partyStatsData
	local IncomingPackets = self._partyStatsData.incomingPackets
	local IncomingPacketsLost = self._partyStatsData.incomingPacketsLost
	local LossPercent = computeLossPercent(IncomingPackets, IncomingPacketsLost)
	PartyStatsData1.incomingLossPercent = LossPercent
	local OutgoingPackets: number = self._partyStatsData.outgoingPackets
	local OutgoingPacketsLost = self._partyStatsData.outgoingPacketsLost
	self._partyStatsData.outgoingLossPercent = computeOutgoingLossPercent(OutgoingPackets, OutgoingPacketsLost)
end

function Module:_clearPartyDataOnDisconnect()
	-- upvalues: Party (copy)
	self._partyStatsData = {}
	self._partyConnectivityData = {}
	self._partyRemoteOperationsData = {}
	self._partySubscriptionsData = {}
	self._partySeries = {}
	self._prevPartySubscriptionBytesBySsrc = {}
	
	if self._source == Party then
		self._statsUpdated:Fire(self._partyStatsData)
	end
end

function Module:_startPartyPipeline()
	-- upvalues: Default (copy), decorateRemoteOperationsPayload (copy), computeSubscriptionBitrates (copy), countActiveIncomingStreams (copy), VoiceDebugFieldMetaModule (copy), Party (copy)
	if not self._partyPollTask then
		self._partyPollGeneration += 1
		local PartyPollGeneration = self._partyPollGeneration
		self._partyPollTask = task.spawn(function()
			-- upvalues: self (copy), PartyPollGeneration (copy), Default (upval), decorateRemoteOperationsPayload (upval), computeSubscriptionBitrates (upval), countActiveIncomingStreams (upval), VoiceDebugFieldMetaModule (upval), Party (upval)
			local v1 = nil
			while self._isRunning and PartyPollGeneration == self._partyPollGeneration do
				local Success, Result = pcall(function(): boolean
					-- upvalues: Default (upval), self (upval), PartyPollGeneration (upval), v1 (ref), decorateRemoteOperationsPayload (upval), computeSubscriptionBitrates (upval), countActiveIncomingStreams (upval), VoiceDebugFieldMetaModule (upval), Party (upval)
					local Enabled1 = false
					local Enabled = false
					
					if game:GetEngineFeature("CEVGetBackgroundState") then
						Enabled1, Enabled = Default:getIsBackgroundDMActive():await()
					end
					if not self._isRunning or PartyPollGeneration ~= self._partyPollGeneration then
						return true
					end
					local IsPartyActive = self._isPartyActive
					self._isPartyActive = Enabled1 and Enabled == true
					
					if IsPartyActive and not self._isPartyActive then
						self:_clearPartyDataOnDisconnect()
						v1 = nil
					end
					local ClockTime = os.clock()
					
					if self._isPartyActive and (not v1 or ClockTime - v1 >= 30) then
						local v2, v3 = Default:getPartyVoiceDebugStats():await()
						
						if not self._isRunning or PartyPollGeneration ~= self._partyPollGeneration then
							return true
						end
						if v2 and v3 then
							local ClockTime1 = os.clock()
							local ClockTimeDelta = v1 and ClockTime1 - v1 or nil
							v1 = ClockTime1
							self._partyStatsData = v3.stats or {}
							self._partyConnectivityData = v3.connectivity or {}
							self._partySubscriptionsData = v3.subscriptions or {}
							local RemoteOperations = v3.remoteOperations or {}
							self._partyRemoteOperationsData = RemoteOperations.nativeNowSeconds and decorateRemoteOperationsPayload(RemoteOperations) or {}
							self:_correctPartyJitterBufferDelay()
							self:_correctPartyAggregateStats(ClockTimeDelta)
							computeSubscriptionBitrates(self._partySubscriptionsData.subscriptions or {}, self._prevPartySubscriptionBytesBySsrc, ClockTimeDelta)
							
							if ClockTimeDelta then
								self._partyStatsData.incomingStreams = countActiveIncomingStreams(self._partySubscriptionsData.subscriptions or {})
							end
							local Timestamp = os.time()
							
							for i, Value in self._partyStatsData do
								local VoiceDebugFieldMetaModuleEntry = VoiceDebugFieldMetaModule[i]
								
								if VoiceDebugFieldMetaModuleEntry and VoiceDebugFieldMetaModuleEntry.plottable and type(Value) == "number" then
									self:_updateSeriesValueInto(self._partySeries, i, Value, Timestamp)
								end
							end
							if self._source == Party then
								self._statsUpdated:Fire(self._partyStatsData)
							end
						end
					end
					return false
				end)
				
				if Success then
					if Result then break end
				else
					warn(string.format("VoiceDebugData: party poll tick failed, continuing next interval: %s", (tostring(Result))))
				end
				task.wait(1)
			end
		end)
	end
end

function Module:pausePartyPoll()
	self._partyPollTask = nil
	self._partyPollGeneration += 1
	self._prevPartySubscriptionBytesBySsrc = {}
end

function Module:resumePartyPoll()
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy)
	if self._isRunning and GetFFlagVoiceDebugConsoleV2Module() then
		self:_startPartyPipeline()
	end
end

function Module:stop()
	self._isRunning = false
	
	if self._statsListenerConnection then
		self._statsListenerConnection:Disconnect()
		self._statsListenerConnection = nil
	end
	self._partyPollTask = nil
	self._partyPollGeneration += 1
	self._prevBytesClock = nil
	self._prevSubscriptionBytesBySsrc = {}
	self._prevPartySubscriptionBytesBySsrc = {}
end

Module._parseCodecFromSdp = parseCodecFromSdp
Module._computeBitrateKbps = computeBitrateKbps
Module._computeIntervalBitrateKbps = computeIntervalBitrateKbps
Module._computeLossPercent = computeLossPercent
Module._computeOutgoingLossPercent = computeOutgoingLossPercent
Module._computeIntervalJitterBufferDelayMs = computeIntervalJitterBufferDelayMs
Module._computeSubscriptionBitrates = computeSubscriptionBitrates
Module._countActiveIncomingStreams = countActiveIncomingStreams
Module._nativeSecondsToWallClockSeconds = nativeSecondsToWallClockSeconds
Module._formatWallClockTime = formatWallClockTime
Module._decorateOperationEntries = decorateOperationEntries
Module._decorateRemoteOperationsPayload = decorateRemoteOperationsPayload

return Module