-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local DependenciesModule = require(CrossExperienceVoice.dependencies)
local Players = game:GetService("Players")
local AnalyticsModule = require(CrossExperienceVoice.Analytics)
local FlagsModule = require(CrossExperienceVoice.Flags)
local LoggingProtocol = DependenciesModule.LoggingProtocol
local CrossExperience = DependenciesModule.CrossExperience
local GetMemStorageKeyFunction = CrossExperience.Utils.getMemStorageKey
local Module = {}
Module.__index = Module
local CevJoinAttemptIdKey = CrossExperience.Constants.CEV_JOIN_ATTEMPT_ID_KEY

function Module.new()
	-- upvalues: AnalyticsModule (copy), Module (copy)
	local Config = {
		previousStatus = nil,
		isInitialized = false,
		eventManager = nil,
		connections = {},
		analytics = AnalyticsModule.Analytics()
	}
	setmetatable(Config, Module)
	
	return Config
end

function Module:initialize(EventManager)
	self.eventManager = EventManager
	self.isInitialized = true
end

function Module:fireCEVAnalyticsEvent(PartyVoiceStateChanged, p1)
	-- upvalues: GetMemStorageKeyFunction (copy), CevJoinAttemptIdKey (copy)
	local p2 = p1 or {}
	p2.cevJoinAttemptId = GetMemStorageKeyFunction(CevJoinAttemptIdKey)
	p2.clientTimeStamp = os.time()
	self.analytics.fireAnalyticsEvent(PartyVoiceStateChanged, p2)
end

function Module:logPartyVoiceTimeout(p1)
	-- upvalues: AnalyticsModule (copy), CrossExperience (copy), Players (copy)
	if self.isInitialized then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceStateChanged, {
			partyId = p1 or "",
			status = CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT,
			previousStatus = self.previousStatus or "",
			userId = if Players.LocalPlayer then Players.LocalPlayer.UserId else 0
		})
	end
end

function Module:logPartyVoiceStatusChanged(p1, p2, p3)
	-- upvalues: FlagsModule (copy), AnalyticsModule (copy)
	if not self.isInitialized then return end
	if self.previousStatus ~= p1.status then
		if FlagsModule.FFlagEnablePartyVoiceStatusChangedDetailAnalytics then
			if FlagsModule.FFlagPartyVoiceLogActiveDM then
				self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceStateChanged, {
					partyId = p2 or "",
					status = p1.status,
					detail = p1.detail or "",
					previousStatus = self.previousStatus or "",
					voiceChannelId = p1.voiceChannelId,
					voiceSessionId = p1.voiceSessionId,
					userId = p1.userId,
					activeDm = p3 or ""
				})
			else
				self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceStateChanged, {
					activeDm = "",
					partyId = p2 or "",
					status = p1.status,
					detail = p1.detail or "",
					previousStatus = self.previousStatus or "",
					voiceChannelId = p1.voiceChannelId,
					voiceSessionId = p1.voiceSessionId,
					userId = p1.userId
				})
			end
		else
			self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceStateChanged, {
				partyId = p2 or "",
				status = p1.status,
				previousStatus = self.previousStatus or "",
				voiceChannelId = p1.voiceChannelId,
				voiceSessionId = p1.voiceSessionId,
				userId = p1.userId
			})
		end
	end
	self.previousStatus = p1.status
end

function Module:logPartyVoiceConnectedState(p1, p2, p3)
	-- upvalues: FlagsModule (copy), AnalyticsModule (copy)
	if not self.isInitialized then return end
	if FlagsModule.FFlagPartyVoiceLogActiveDM then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceConnectedParticipantsOnJoin, {
			userId = if p1.userId then p1.userId else 0,
			partyId = p2 or "",
			status = if p1.status then p1.status else "",
			voiceChannelId = if p1.voiceChannelId then p1.voiceChannelId else "",
			voiceSessionId = if p1.voiceSessionId then p1.voiceSessionId else "",
			voicePlaySessionId = if p1.voicePlaySessionId then p1.voicePlaySessionId else "",
			participants = if p1.participants then p1.participants else "",
			numberActive = p1.numberActive or 0,
			activeDm = p3 or ""
		})
	else
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceConnectedParticipantsOnJoin, {
			activeDm = "",
			userId = if p1.userId then p1.userId else 0,
			partyId = p2 or "",
			status = if p1.status then p1.status else "",
			voiceChannelId = if p1.voiceChannelId then p1.voiceChannelId else "",
			voiceSessionId = if p1.voiceSessionId then p1.voiceSessionId else "",
			voicePlaySessionId = if p1.voicePlaySessionId then p1.voicePlaySessionId else "",
			participants = if p1.participants then p1.participants else "",
			numberActive = p1.numberActive or 0
		})
	end
	self:logLaunchFlowEndEvent()
end

function Module:logPartyVoiceJoinAttempt(p1)
	-- upvalues: FlagsModule (copy), AnalyticsModule (copy)
	if not self.isInitialized then return end
	if FlagsModule.FFlagPartyVoiceLogActiveDM then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceJoinAttempt, {
			userId = if p1.userId then p1.userId else 0,
			partyId = if p1.partyId then p1.partyId else "",
			targetPlaceId = if p1.targetPlaceId then p1.targetPlaceId else 0,
			isConnected = if p1.isConnected then p1.isConnected else false,
			activeDm = if p1.activeDm then p1.activeDm else ""
		})
	else
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceJoinAttempt, {
			activeDm = "",
			userId = if p1.userId then p1.userId else 0,
			partyId = if p1.partyId then p1.partyId else "",
			targetPlaceId = if p1.targetPlaceId then p1.targetPlaceId else 0,
			isConnected = if p1.isConnected then p1.isConnected else false
		})
	end
	self:logLaunchFlowBeginEvent()
end

function Module:logLaunchFlowBeginEvent()
	-- upvalues: LoggingProtocol (copy)
	LoggingProtocol.default:logEvent("party_voice_launch_flow_begin")
end

function Module:logLaunchFlowEndEvent()
	-- upvalues: LoggingProtocol (copy)
	LoggingProtocol.default:logEvent("party_voice_launch_flow_end")
end

function Module:logPartyVoiceJoinFailure(PartyId, p1, p2)
	-- upvalues: AnalyticsModule (copy)
	if self.isInitialized then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceJoinFailure, {
			partyId = PartyId,
			errorMessage = p1 or "",
			userId = p2 or 0
		})
	end
end

function Module:logPartyVoiceUnmuteParticipant(PartyId, p1)
	-- upvalues: AnalyticsModule (copy)
	if self.isInitialized then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceUnmuteParticipant, { partyId = PartyId, userId = p1 or 0 })
	end
end

function Module:logPartyVoiceMuteParticipant(PartyId, p1)
	-- upvalues: AnalyticsModule (copy)
	if self.isInitialized then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceMuteParticipant, { partyId = PartyId, userId = p1 or 0 })
	end
end

function Module:logPartyVoiceBlockParticipant(PartyId, p1)
	-- upvalues: AnalyticsModule (copy)
	if self.isInitialized then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceBlockParticipant, { partyId = PartyId, userId = p1 or 0 })
	end
end

function Module:logPartyVoiceUnblockParticipant(PartyId, p1)
	-- upvalues: AnalyticsModule (copy)
	if self.isInitialized then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceUnblockParticipant, { partyId = PartyId, userId = p1 or 0 })
	end
end

function Module:logPartyVoiceOnCrossExperienceStartedSignalReceived(HasExperienceStarted, IsActiveDM)
	-- upvalues: AnalyticsModule (copy)
	if self.isInitialized then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceOnCrossExperienceStartedSignalReceived, {
			hasExperienceStarted = HasExperienceStarted,
			isActiveDM = IsActiveDM
		})
	end
end

function Module:logPartyVoiceStateChangeHandlerRun(IsActiveDM, p1)
	-- upvalues: AnalyticsModule (copy)
	if self.isInitialized then
		self:fireCEVAnalyticsEvent(AnalyticsModule.EventNames.PartyVoiceStateChangeHandlerRun, {
			isActiveDM = IsActiveDM,
			status = p1.status,
			detail = p1.detail or ""
		})
	end
end

function Module:reset()
	self.previousStatus = nil
end

Module.default = Module.new()

return Module