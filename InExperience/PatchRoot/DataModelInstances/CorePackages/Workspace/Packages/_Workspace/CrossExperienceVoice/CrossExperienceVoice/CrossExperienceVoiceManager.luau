-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.2ms ]]

local CrossExperienceVoice = script:FindFirstAncestor("CrossExperienceVoice")
local ExperienceService = game:GetService("ExperienceService")
local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local DependenciesModule = require(CrossExperienceVoice.dependencies)
local Promise = DependenciesModule.Promise
local CrossExperience = DependenciesModule.CrossExperience
local Communication = CrossExperience.Communication
local SharedFlags = DependenciesModule.SharedFlags
local LuauPolyfill = DependenciesModule.LuauPolyfill
local ConstantsModule = require(CrossExperienceVoice.Common.Constants)
local CrossExperienceVoiceAnalyticsModule = require(CrossExperienceVoice.CrossExperienceVoiceAnalytics)
local LoggerModule = require(CrossExperienceVoice.Logger)
local FlagsModule = require(CrossExperienceVoice.Flags)
local CreatePersistenceMiddlewareFunction = CrossExperience.Middlewares.createPersistenceMiddleware
local Module = {}
Module.__index = Module
local GetFFlagJoinCrossExpVoiceWithPartyIdFunction = SharedFlags.getFFlagJoinCrossExpVoiceWithPartyId
local GetFFlagEnableCrossExpVoiceMemoryCheckFunction = SharedFlags.getFFlagEnableCrossExpVoiceMemoryCheck
local GetFFlagEnableCrossExperienceVoiceCaptureMuteFunction = SharedFlags.GetFFlagEnableCrossExperienceVoiceCaptureMute
local FStringTimeoutLoadingLocalPlayerInBackgroundDM = SharedFlags.FStringTimeoutLoadingLocalPlayerInBackgroundDM
local AudioFocusManagementEngineFeature = game:GetEngineFeature("AudioFocusManagement")
local RecordJoinAttemptIdForCEVEngineFeature = game:GetEngineFeature("RecordJoinAttemptIdForCEV")
local FIntPartyVoiceJoinRequestPulseCheckTimeout = SharedFlags.FIntPartyVoiceJoinRequestPulseCheckTimeout
local BackgroundDmStatus = CrossExperience.Constants.BACKGROUND_DM_STATUS
local AudioFocusManagement = CrossExperience.Constants.AUDIO_FOCUS_MANAGEMENT
local LocalPlayerLoadingTimeoutEnum = CrossExperience.Constants.LOCAL_PLAYER_LOADING_TIMEOUT_ENUM
local CevJoinAttemptIdKey = CrossExperience.Constants.CEV_JOIN_ATTEMPT_ID_KEY
local PersistenceMiddleware = CreatePersistenceMiddlewareFunction({
	storeKey = CrossExperience.Constants.STORAGE_CEV_STORE_KEY
})
local SetTimeoutFunction = LuauPolyfill.setTimeout
local ClearTimeoutFunction = LuauPolyfill.clearTimeout
local FFlagFixCrossExperienceVoiceExecutePrint = SharedFlags.FFlagFixCrossExperienceVoiceExecutePrint
local CrossExpVoicePlaceId = game:DefineFastString("CrossExpVoicePlaceId", (tostring(ConstantsModule.DEFAULT_EXPERIENCE_PLACE_ID)))

local function v27() end

local function v28() --[[ Line: 132 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: CrossExperience (copy)
	return if game.PlaceId == 0 then CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP else CrossExperience.Constants.EXPERIENCE_TYPE_UGC
end

function Module.new()
	-- upvalues: CrossExperience (copy), CrossExperienceVoiceAnalyticsModule (copy), Module (copy), v28 (copy)
	local Data = {
		joinRequestPulseCheckId = nil,
		isInitialized = false,
		isConnected = false,
		shouldIgnoreMemoryWarning = false,
		hasExperienceStarted = false,
		observersInitialized = false,
		currentCevJoinAttemptId = nil,
		isActiveDM = true,
		connections = {},
		ExperienceJoined = Instance.new("BindableEvent"),
		ExperienceJoinFailed = Instance.new("BindableEvent"),
		ExperienceLeft = Instance.new("BindableEvent"),
		JoinFeasibilityCheckPerformed = Instance.new("BindableEvent"),
		JoinRequestPulseCheck = Instance.new("BindableEvent"),
		JoinRequested = Instance.new("BindableEvent"),
		JoinRequestSubmitted = Instance.new("BindableEvent"),
		MemoryLow = Instance.new("BindableEvent"),
		VoiceEuModalConsented = Instance.new("BindableEvent"),
		VoiceEuModalRefused = Instance.new("BindableEvent"),
		cevEventManager = CrossExperience.EventManager.new(v28(), false),
		voiceAnalytics = CrossExperienceVoiceAnalyticsModule.default
	}
	setmetatable(Data, Module)
	
	return Data
end

function Module:logPartyVoiceTimeout()
	self.voiceAnalytics:logPartyVoiceTimeout(self.currentPartyId)
end

function Module:initialize()
	-- upvalues: ExperienceService (copy), CrossExperience (copy), LoggerModule (copy), FlagsModule (copy), FStringTimeoutLoadingLocalPlayerInBackgroundDM (copy), LocalPlayerLoadingTimeoutEnum (copy), Players (copy), GetFFlagEnableCrossExpVoiceMemoryCheckFunction (copy), NotificationService (copy), v28 (copy)
	self.voiceAnalytics:initialize(self.cevEventManager)
	
	if self.isInitialized ~= true then
		table.insert(self.connections, ExperienceService:RegisterForExperienceJoin(function()
			-- upvalues: CrossExperience (upval), self (copy), v28 (upval)
			if v28() == CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP then
				self.isActiveDM = false
			end
		end))
		table.insert(self.connections, ExperienceService:RegisterForExperienceLeave(function()
			-- upvalues: CrossExperience (upval), self (copy), v28 (upval)
			if v28() == CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP then
				self.isActiveDM = true
			end
		end))
		table.insert(self.connections, ExperienceService.OnCrossExperienceStarted:Connect(function(_, _)
			-- upvalues: self (copy), LoggerModule (upval), CrossExperience (upval), FlagsModule (upval), FStringTimeoutLoadingLocalPlayerInBackgroundDM (upval), LocalPlayerLoadingTimeoutEnum (upval), Players (upval), GetFFlagEnableCrossExpVoiceMemoryCheckFunction (upval)
			self.voiceAnalytics:logPartyVoiceOnCrossExperienceStartedSignalReceived(self.hasExperienceStarted, self.isActiveDM)
			
			if self.hasExperienceStarted then return end
			if self.observersInitialized then
				LoggerModule:info("Observers already initialized, skipping duplicate setup")
				
				return
			end
			self.observersInitialized = true
			LoggerModule:info("Initializing observers for the first time")
			self.cevEventManager:addObserver(CrossExperience.Constants.EVENTS.PARTY_VOICE_STATUS_CHANGED, function(p1)
				-- upvalues: self (upval), FlagsModule (upval), CrossExperience (upval), FStringTimeoutLoadingLocalPlayerInBackgroundDM (upval), LocalPlayerLoadingTimeoutEnum (upval)
				self.voiceAnalytics:logPartyVoiceStateChangeHandlerRun(self.isActiveDM, p1)
				
				if not self.isActiveDM then return end
				if FlagsModule.FFlagFireErrorRCCTimeoutSignal and p1.status == CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT then
					self.voiceAnalytics:logPartyVoiceTimeout(self.currentPartyId)
				elseif FlagsModule.FFlagPartyVoiceLogActiveDM then
					local ExperienceTypeLuaapp = if self.isActiveDM then CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP else CrossExperience.Constants.EXPERIENCE_TYPE_UGC
					
					if p1.status == CrossExperience.Constants.VOICE_STATUS.VOICE_CONNECTED then
						self.voiceAnalytics:logPartyVoiceConnectedState(p1, self.currentPartyId, ExperienceTypeLuaapp)
					end
					self.voiceAnalytics:logPartyVoiceStatusChanged(p1, self.currentPartyId, ExperienceTypeLuaapp)
				else
					if p1.status == CrossExperience.Constants.VOICE_STATUS.VOICE_CONNECTED then
						self.voiceAnalytics:logPartyVoiceConnectedState(p1, self.currentPartyId, "")
					end
					self.voiceAnalytics:logPartyVoiceStatusChanged(p1, self.currentPartyId, "")
				end
				if FStringTimeoutLoadingLocalPlayerInBackgroundDM ~= LocalPlayerLoadingTimeoutEnum.Disable and p1.status == CrossExperience.Constants.VOICE_STATUS.ERROR_BACKGROUND_DM_LOAD_LOCALPLAYER_TIMEOUT or (p1.status == CrossExperience.Constants.VOICE_STATUS.ERROR_VOICE_DISCONNECTED or FlagsModule.FFlagFireErrorRCCTimeoutSignal and p1.status == CrossExperience.Constants.VOICE_STATUS.ERROR_RCC_TIMEOUT) then
					self:leave()
				end
			end)
			self.cevEventManager:addObserver(CrossExperience.Constants.EVENTS.PARTY_VOICE_GAME_JOIN_FAILED, function(p1)
				-- upvalues: self (upval), Players (upval)
				self.ExperienceJoinFailed:Fire()
				self.voiceAnalytics:logPartyVoiceJoinFailure(self.currentPartyId, if p1 and p1.state then "PARTY_VOICE_GAME_JOIN_FAILED:" .. tostring(p1.state) else "PARTY_VOICE_GAME_JOIN_FAILED:-1", if Players.LocalPlayer then Players.LocalPlayer.UserId else 0)
			end)
			
			if GetFFlagEnableCrossExpVoiceMemoryCheckFunction() then
				self.cevEventManager:addObserver(CrossExperience.Constants.EVENTS.PARTY_VOICE_MEMORY_LOW, function()
					-- upvalues: self (upval)
					self:ignoreMemoryWarning()
					
					if not self.shouldIgnoreMemoryWarning then
						self.MemoryLow:Fire()
						self.shouldIgnoreMemoryWarning = true
					end
				end)
			end
			self.ExperienceJoined:Fire()
			self.hasExperienceStarted = true
		end))
		table.insert(self.connections, ExperienceService.OnCrossExperienceStopped:Connect(function(_, _)
			-- upvalues: self (copy)
			self:disconnect()
			self.ExperienceLeft:Fire()
			self:resetCEVMemStorage()
		end))
		table.insert(self.connections, NotificationService.RobloxEventReceived:Connect(function(EventData)
			-- upvalues: self (copy)
			if EventData.detailType == "SignOut" then
				self:onUserLogout()
			end
		end))
		self.isInitialized = true
	end
end

function Module:onUserLogout()
	if self.hasExperienceStarted then
		self:leave()
	end
	if self.isConnected then
		self:disconnect()
		self.ExperienceLeft:Fire()
		self:resetCEVMemStorage()
	end
end

function Module:getIsConnected()
	return self.isConnected
end

function Module:setAsDisconnected()
	self.isConnected = false
	self.hasExperienceStarted = false
	
	if self.ExperienceLeft then
		self.ExperienceLeft:Fire()
	end
end

function Module:setAsConnected()
	if not self.isInitialized then
		self:initialize()
	end
	self.isConnected = true
	self.hasExperienceStarted = true
	self.ExperienceJoined:Fire()
end

function Module:getIsBackgroundDMActive()
	-- upvalues: Promise (copy), Communication (copy), CrossExperience (copy), BackgroundDmStatus (copy)
	return Promise.new(function(Callback, Callback1)
		-- upvalues: Communication (upval), CrossExperience (upval), BackgroundDmStatus (upval)
		Communication.execute(CrossExperience.Constants.COMMUNICATIONS.EXECUTE_GET_BACKGROUND_DM_STATE, {}, function(p1)
			-- upvalues: Callback (copy), BackgroundDmStatus (upval)
			Callback(p1.status == BackgroundDmStatus.ACTIVE or p1.status == BackgroundDmStatus.BACKGROUND)
		end, function()
			-- upvalues: Callback1 (copy)
			Callback1()
		end)
	end)
end

function Module:getPartyVoiceDebugStats()
	-- upvalues: Promise (copy), Communication (copy), CrossExperience (copy)
	if game:GetEngineFeature("VoiceChatDevConsoleTab2Enabled") then
		return Promise.new(function(Callback1, Callback)
			-- upvalues: Communication (upval), CrossExperience (upval)
			Communication.execute(CrossExperience.Constants.COMMUNICATIONS.EXECUTE_GET_PARTY_VOICE_DEBUG_STATS, {}, function(p1)
				-- upvalues: Callback1 (copy)
				Callback1(p1)
			end, function()
				-- upvalues: Callback (copy)
				Callback()
			end)
		end)
	else
		return Promise.resolve({})
	end
end

function Module:performJoinFeasibilityCheck()
	-- upvalues: GetFFlagEnableCrossExpVoiceMemoryCheckFunction (copy), CrossExperience (copy), FFlagFixCrossExperienceVoiceExecutePrint (copy), LoggerModule (copy)
	if not GetFFlagEnableCrossExpVoiceMemoryCheckFunction() then
		return true
	end
	local Success, Result = pcall(function()
		return game:GetService("PerformanceControlService")
	end)
	
	if not Success or not Result then
		self.JoinFeasibilityCheckPerformed:Fire(false)
		
		return false
	end
	local Success1, Result1 = pcall(function()
		-- upvalues: Result (copy), CrossExperience (upval)
		return Result:IsCrossExperienceLaunchFeasible(CrossExperience.Constants.EXPERIENCE_TYPE_VOICE)
	end)
	
	if Success1 then
		self.JoinFeasibilityCheckPerformed:Fire(Result1)
		
		return Result1
	end
	if FFlagFixCrossExperienceVoiceExecutePrint then
		LoggerModule:warning("performJoinFeasibilityCheck() - failed to check feasibility", Result1)
	else
		LoggerModule:warn("performJoinFeasibilityCheck() - failed to check feasibility", Result1)
	end
	self.JoinFeasibilityCheckPerformed:Fire(false)
	
	return false
end

function Module:ignoreMemoryWarning()
	-- upvalues: GetFFlagEnableCrossExpVoiceMemoryCheckFunction (copy), Communication (copy), CrossExperience (copy), v27 (copy)
	if GetFFlagEnableCrossExpVoiceMemoryCheckFunction() then
		Communication.execute(CrossExperience.Constants.COMMUNICATIONS.EXECUTE_PARTY_VOICE_IGNORE_LOW_MEMORY, {}, v27, v27)
	end
end

function Module:join(p1)
	-- upvalues: CrossExpVoicePlaceId (copy), FFlagFixCrossExperienceVoiceExecutePrint (copy), LoggerModule (copy), HttpService (copy), MemStorageService (copy), CevJoinAttemptIdKey (copy), Players (copy), CrossExperience (copy), FIntPartyVoiceJoinRequestPulseCheckTimeout (copy), ClearTimeoutFunction (copy), SetTimeoutFunction (copy), GetFFlagJoinCrossExpVoiceWithPartyIdFunction (copy), ExperienceService (copy), RecordJoinAttemptIdForCEVEngineFeature (copy)
	if p1.shouldIgnoreMemoryWarning then
		self.shouldIgnoreMemoryWarning = true
	end
	if not self.isInitialized then
		self:initialize()
	end
	local Number: number? = tonumber(CrossExpVoicePlaceId)
	
	if self.isConnected and not p1.force then
		if FFlagFixCrossExperienceVoiceExecutePrint then
			LoggerModule:info("CrossExperienceVoiceManager:join() - already connected, returning early.")
		else
			print("CrossExperienceVoiceManager:join() - already connected, returning early.")
		end
		self.JoinRequestSubmitted:Fire(true)
	else
		if game:GetEngineFeature("CEVGetBackgroundState") then
			local v1, v2 = self:getIsBackgroundDMActive():await()
			
			if v1 and v2 and not p1.force then
				self:setAsConnected()
				self.JoinRequestSubmitted:Fire(true)
				
				return
			end
		end
		self.currentCevJoinAttemptId = HttpService:GenerateGUID(false)
		pcall(function()
			-- upvalues: MemStorageService (upval), CevJoinAttemptIdKey (upval), self (copy)
			MemStorageService:SetItem(CevJoinAttemptIdKey, self.currentCevJoinAttemptId)
		end)
		self.voiceAnalytics:logPartyVoiceJoinAttempt({
			isConnected = self.isConnected,
			targetPlaceId = Number,
			partyId = p1.partyId,
			userId = if Players.LocalPlayer then Players.LocalPlayer.UserId else 0,
			activeDm = if self.isActiveDM then CrossExperience.Constants.EXPERIENCE_TYPE_LUAAPP else CrossExperience.Constants.EXPERIENCE_TYPE_UGC
		})
		self.JoinRequested:Fire()
		
		if FIntPartyVoiceJoinRequestPulseCheckTimeout > 0 then
			if self.joinRequestPulseCheckId then
				ClearTimeoutFunction(self.joinRequestPulseCheckId)
				self.joinRequestPulseCheckId = nil
			end
			self.joinRequestPulseCheckId = SetTimeoutFunction(function()
				-- upvalues: self (copy)
				self.JoinRequestPulseCheck:Fire()
			end, FIntPartyVoiceJoinRequestPulseCheckTimeout)
		end
		self.isConnected = true
		
		if GetFFlagJoinCrossExpVoiceWithPartyIdFunction() then
			if p1 and p1.partyId then
				self.currentPartyId = p1.partyId
				local Success1, Result1 = pcall(function()
					-- upvalues: LoggerModule (upval), p1 (copy), ExperienceService (upval), CrossExperience (upval), Number (copy), RecordJoinAttemptIdForCEVEngineFeature (upval), self (copy)
					LoggerModule:info("CrossExperienceVoiceManager:join() - starting cross experience voice with partyId " .. p1.partyId)
					ExperienceService:StartCrossExperience(CrossExperience.Constants.EXPERIENCE_TYPE_VOICE, {
						partyId = p1.partyId,
						placeId = Number,
						joinAttemptId = if RecordJoinAttemptIdForCEVEngineFeature then self.currentCevJoinAttemptId else nil
					})
				end)
				
				if not Success1 then
					if FFlagFixCrossExperienceVoiceExecutePrint then
						LoggerModule:warning("Failed to join cross experience voice with partyId " .. p1.partyId, Result1)
					else
						LoggerModule:warn("Failed to join cross experience voice with partyId " .. p1.partyId, Result1)
					end
					self.voiceAnalytics:logPartyVoiceJoinFailure(p1.partyId, Result1, if Players.LocalPlayer then Players.LocalPlayer.UserId else 0)
					self.currentPartyId = nil
				end
			else
				if FFlagFixCrossExperienceVoiceExecutePrint then
					LoggerModule:warning("CrossExperienceVoiceManager:join() - params.partyId is required to join cross experience voice")
				else
					LoggerModule:warn("CrossExperienceVoiceManager:join() - params.partyId is required to join cross experience voice")
				end
				self.isConnected = false
				self.currentPartyId = nil
				self.JoinRequestSubmitted:Fire(self.isConnected)
				
				return
			end
		else
			local Success, Result = pcall(function()
				-- upvalues: LoggerModule (upval), ExperienceService (upval), CrossExperience (upval), Number (copy), RecordJoinAttemptIdForCEVEngineFeature (upval), self (copy)
				LoggerModule:info("CrossExperienceVoiceManager:join() - starting cross experience voice")
				ExperienceService:StartCrossExperience(CrossExperience.Constants.EXPERIENCE_TYPE_VOICE, {
					placeId = Number,
					joinAttemptId = if RecordJoinAttemptIdForCEVEngineFeature then self.currentCevJoinAttemptId else nil
				})
			end)
			
			if not Success then
				if FFlagFixCrossExperienceVoiceExecutePrint then
					LoggerModule:warning("Failed to join cross experience voice: ", Result)
				else
					LoggerModule:warn("Failed to join cross experience voice: ", Result)
				end
				self.isConnected = false
				self.currentPartyId = nil
			end
		end
		self.JoinRequestSubmitted:Fire(self.isConnected)
	end
end

function Module:changeInputDevice(DeviceName, DeviceGuid)
	-- upvalues: Communication (copy), CrossExperience (copy), v27 (copy)
	Communication.execute(CrossExperience.Constants.COMMUNICATIONS.EXECUTE_CHANGE_PARTY_VOICE_INPUT_DEVICE, { deviceName = DeviceName, deviceGuid = DeviceGuid }, v27, v27)
end

function Module:changeOutputDevice(DeviceName, DeviceGuid)
	-- upvalues: Communication (copy), CrossExperience (copy), v27 (copy)
	Communication.execute(CrossExperience.Constants.COMMUNICATIONS.EXECUTE_CHANGE_PARTY_VOICE_OUTPUT_DEVICE, { deviceName = DeviceName, deviceGuid = DeviceGuid }, v27, v27)
end

function Module:muteVoiceParticipant(UserId)
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.MUTE_PARTY_VOICE_PARTICIPANT, { userId = UserId })
	self.voiceAnalytics:logPartyVoiceMuteParticipant(self.currentPartyId, UserId)
end

function Module:unmuteVoiceParticipant(UserId)
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.UNMUTE_PARTY_VOICE_PARTICIPANT, { userId = UserId })
	self.voiceAnalytics:logPartyVoiceUnmuteParticipant(self.currentPartyId, UserId)
end

function Module:enableVoiceChanger(UserId)
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.ENABLE_PARTY_VOICE_CHANGER, { userId = UserId })
end

function Module:disableVoiceChanger(UserId)
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.DISABLE_PARTY_VOICE_CHANGER, { userId = UserId })
end

function Module:setVoicePack(VoicePackName)
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.SET_PARTY_VOICE_PACK, { voicePackName = VoicePackName })
end

function Module:enableHearMyself(UserId)
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.ENABLE_PARTY_VOICE_CHANGER_FEEDBACK, { userId = UserId })
end

function Module:disableHearMyself(UserId)
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.DISABLE_PARTY_VOICE_CHANGER_FEEDBACK, { userId = UserId })
end

function Module:blockVoiceParticipant(UserId)
	-- upvalues: CrossExperience (copy)
	if self.isConnected then
		self.cevEventManager:notify(CrossExperience.Constants.EVENTS.PARTY_VOICE_BLOCK_PARTICIPANT, { userId = UserId })
		self.voiceAnalytics:logPartyVoiceBlockParticipant(self.currentPartyId, UserId)
	end
end

function Module:unblockVoiceParticipant(UserId)
	-- upvalues: CrossExperience (copy)
	if self.isConnected then
		self.cevEventManager:notify(CrossExperience.Constants.EVENTS.PARTY_VOICE_UNBLOCK_PARTICIPANT, { userId = UserId })
		self.voiceAnalytics:logPartyVoiceUnblockParticipant(self.currentPartyId, UserId)
	end
end

function Module:dumpDebugData()
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.DEBUG_COMMAND, { name = "dump_session" })
end

function Module:leave()
	-- upvalues: ExperienceService (copy), CrossExperience (copy), ClearTimeoutFunction (copy)
	ExperienceService:StopCrossExperience(CrossExperience.Constants.EXPERIENCE_TYPE_VOICE, {})
	
	if self.joinRequestPulseCheckId then
		ClearTimeoutFunction(self.joinRequestPulseCheckId)
		self.joinRequestPulseCheckId = nil
	end
	self.voiceAnalytics:reset()
end

function Module:rejoinVoice()
	-- upvalues: CrossExperience (copy)
	self.cevEventManager:notify(CrossExperience.Constants.EVENTS.PARTY_VOICE_RECONNECT_REQUESTED, {})
end

function Module:resetCEVMemStorage()
	-- upvalues: MemStorageService (copy), CevJoinAttemptIdKey (copy)
	self.currentCevJoinAttemptId = nil
	pcall(function()
		-- upvalues: MemStorageService (upval), CevJoinAttemptIdKey (upval)
		MemStorageService:RemoveItem(CevJoinAttemptIdKey)
	end)
end

function Module:disconnect()
	-- upvalues: LoggerModule (copy), ClearTimeoutFunction (copy), PersistenceMiddleware (copy)
	self.isConnected = false
	self.currentPartyId = nil
	self.hasExperienceStarted = false
	self.shouldIgnoreMemoryWarning = false
	LoggerModule:info("Disconnecting, resetting observers")
	self.observersInitialized = false
	
	if self.joinRequestPulseCheckId then
		ClearTimeoutFunction(self.joinRequestPulseCheckId)
		self.joinRequestPulseCheckId = nil
	end
	PersistenceMiddleware.clean()
end

function Module:getAudioFocusService()
	-- upvalues: AudioFocusManagementEngineFeature (copy)
	if AudioFocusManagementEngineFeature then
		local Success, Result = pcall(function()
			return game:GetService("AudioFocusService")
		end)
		
		return if Success and Result then Result else nil
	else
		return nil
	end
end

function Module:getCurrentAudioContext()
	local AudioFocusService = self:getAudioFocusService()
	
	if AudioFocusService == nil then
		return -1
	else
		return AudioFocusService:GetFocusedContextId()
	end
end

function Module:toggleAudioFocus()
	-- upvalues: AudioFocusManagement (copy)
	local AudioFocusService = self:getAudioFocusService()
	
	if AudioFocusService == nil then return end
	local Flag = false
	local Flag1 = false
	
	for ContextId, _ in pairs((AudioFocusService:GetRegisteredContexts())) do
		if ContextId == AudioFocusManagement.CEV.CONTEXT_ID then
			Flag = true
		end
		if ContextId == AudioFocusManagement.UGC.CONTEXT_ID then
			Flag1 = true
		end
	end
	if Flag and Flag1 then
		AudioFocusService:AcquireFocus(AudioFocusService:GetFocusedContextId() == AudioFocusManagement.CEV.CONTEXT_ID and AudioFocusManagement.UGC.CONTEXT_ID or AudioFocusManagement.CEV.CONTEXT_ID)
	end
end

function Module:muteAll(Context)
	-- upvalues: GetFFlagEnableCrossExperienceVoiceCaptureMuteFunction (copy), CrossExperience (copy)
	if not GetFFlagEnableCrossExperienceVoiceCaptureMuteFunction() then return end
	if self.isConnected then
		self.cevEventManager:notify(CrossExperience.Constants.EVENTS.PARTY_VOICE_MUTE_ALL, { context = Context })
	end
end

function Module:unmuteAll(Context)
	-- upvalues: GetFFlagEnableCrossExperienceVoiceCaptureMuteFunction (copy), CrossExperience (copy)
	if not GetFFlagEnableCrossExperienceVoiceCaptureMuteFunction() then return end
	if self.isConnected then
		self.cevEventManager:notify(CrossExperience.Constants.EVENTS.PARTY_VOICE_UNMUTE_ALL, { context = Context })
	end
end

function Module:signalCevReadinessSync()
	-- upvalues: CrossExperience (copy)
	if game:GetEngineFeature("CevReadinessSync") then
		self.cevEventManager:notify(CrossExperience.Constants.EVENTS.FOREGROUND_UI_READY, {})
	end
end

Module.default = Module.new()

return Module