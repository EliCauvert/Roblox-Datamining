-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local PromiseModule = require(CorePackages.Packages.Promise)
local NewResult = require(CorePackages.Workspace.Packages.CoreScriptsInitializer).CoreLogger:new(script.Name)
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local ConstantsModule = require(RobloxGui.Modules.VoiceChat.Constants)
local Default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local CrossExperienceModule = require(CorePackages.Workspace.Packages.CrossExperience)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local Constants = CrossExperienceModule.Constants
local FIntPartyVoiceUndeafenDelayMS = SharedFlagsModule.FIntPartyVoiceUndeafenDelayMS
local FixJoinVoiceDelayedAFMInit = game:DefineFastFlag("FixJoinVoiceDelayedAFMInit", false)
local Flag = false
local VoiceChatState = nil
local Flag1 = false
local Flag2 = false
local Flag3 = false
local Flag4 = false
local DelayedThread = nil

if GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoiceFunction() then
	Default:subscribe("OnStateChanged", function(_, VoiceChatState1)
		-- upvalues: VoiceChatState (ref), Flag2 (ref)
		VoiceChatState = VoiceChatState1
		
		if VoiceChatState1 == Enum.VoiceChatState.Ended then
			Flag2 = false
		end
	end)
	Default.VoiceJoinProgressChanged.Event:Connect(function(Suspended)
		-- upvalues: ConstantsModule (copy), Flag (ref)
		if Suspended == ConstantsModule.VOICE_JOIN_PROGRESS.Suspended then
			Flag = true
		end
	end)
	
	function performVoiceOperationWhenReady(Callback)
		-- upvalues: Default (copy), NewResult (copy)
		Default:asyncInit():andThen(function()
			-- upvalues: Callback (copy)
			Callback()
		end):catch(function()
			-- upvalues: NewResult (upval)
			NewResult:info("VCSM was not initialized to perform operation [CEV ExperienceAudioFocusBinder]")
		end)
	end
	
	function isConnectedToPublicVoice(): boolean
		-- upvalues: Default (copy), VoiceChatState (ref)
		return not Default:ShouldShowJoinVoice() or VoiceChatState == Enum.VoiceChatState.Joined
	end
	
	function initializeAFM()
		-- upvalues: FixJoinVoiceDelayedAFMInit (copy), Flag1 (ref), NewResult (copy), Constants (copy), FIntPartyVoiceUndeafenDelayMS (copy), DelayedThread (ref), Default (copy), PromiseModule (copy), Flag2 (ref), Flag (ref), Flag4 (ref)
		if FixJoinVoiceDelayedAFMInit and Flag1 then
			NewResult:info("VCSM was already initialized [CEV ExperienceAudioFocusBinder]")
			
			return
		end
		if FixJoinVoiceDelayedAFMInit then
			Flag1 = true
		end
		local Success, Result = pcall(function()
			return game:GetService("AudioFocusService")
		end)
		
		if Success and Result then
			local ContextId = Constants.AUDIO_FOCUS_MANAGEMENT.UGC.CONTEXT_ID
			local FocusPriority = Constants.AUDIO_FOCUS_MANAGEMENT.UGC.FOCUS_PRIORITY
			Result:RegisterContextIdFromLua(ContextId)
			
			local function v23()
				-- upvalues: FIntPartyVoiceUndeafenDelayMS (upval), DelayedThread (upval), Default (upval)
				if isConnectedToPublicVoice() then
					if FIntPartyVoiceUndeafenDelayMS > 0 and DelayedThread then
						task.cancel(DelayedThread)
						DelayedThread = nil
					end
					Default:MuteAll(true, "AudioFocusManagement UGC")
					
					if not Default.localMuted then
						Default:ToggleMic("AudioFocusManagement - UGC deafenAll")
					end
					Default:HideVoiceUI()
				end
			end
			
			local function v24()
				-- upvalues: FIntPartyVoiceUndeafenDelayMS (upval), DelayedThread (upval), Default (upval)
				if isConnectedToPublicVoice() then
					if FIntPartyVoiceUndeafenDelayMS > 0 and DelayedThread then
						task.cancel(DelayedThread)
						DelayedThread = nil
					end
					Default:MuteAll(false, "AudioFocusManagement UGC")
					
					if not Default.localMuted then
						Default:ToggleMic("AudioFocusManagement - UGC undeafenAll")
					end
					Default:ShowVoiceUI()
				end
			end
			
			Result.OnDeafenVoiceAudio:Connect(function(ContextId1)
				-- upvalues: ContextId (copy), FIntPartyVoiceUndeafenDelayMS (upval), DelayedThread (upval), NewResult (upval), v23 (copy)
				if ContextId1 == ContextId then
					if FIntPartyVoiceUndeafenDelayMS > 0 and DelayedThread then
						task.cancel(DelayedThread)
						DelayedThread = nil
					end
					NewResult:info("UGC OnDeafenVoiceAudio fired" .. ContextId1)
					performVoiceOperationWhenReady(v23)
				end
			end)
			Result.OnUndeafenVoiceAudio:Connect(function(ContextId1)
				-- upvalues: ContextId (copy), FIntPartyVoiceUndeafenDelayMS (upval), DelayedThread (upval), NewResult (upval), v24 (copy)
				if ContextId1 == ContextId then
					if FIntPartyVoiceUndeafenDelayMS > 0 then
						if DelayedThread then
							task.cancel(DelayedThread)
						end
						DelayedThread = task.delay(FIntPartyVoiceUndeafenDelayMS / 1000, function()
							-- upvalues: DelayedThread (upval), NewResult (upval), ContextId1 (copy), v24 (upval)
							DelayedThread = nil
							NewResult:info("UGC OnUndeafenVoiceAudio fired delayed" .. ContextId1)
							performVoiceOperationWhenReady(v24)
						end)
					else
						NewResult:info("UGC OnUndeafenVoiceAudio fired" .. ContextId1)
						performVoiceOperationWhenReady(v24)
					end
				end
			end)
			
			local function _(p1, p2)
				-- upvalues: NewResult (upval), PromiseModule (upval), Result (copy)
				NewResult:info("UGC requestAudioFocusWithPromise - id: {} - priority: {}", p1, p2)
				
				return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
					-- upvalues: Result (upval), p1 (copy), p2 (copy), NewResult (upval)
					local Success, Result1 = pcall(Result.RequestFocus, Result, p1, p2)
					
					if Success then
						NewResult:info("UGC requestAudioFocusWithPromise - focusGranted: {}", Result1)
						Callback(Result1)
					else
						NewResult:info("UGC requestAudioFocusWithPromise - rejected")
						Callback1("Failed to call RequestFocus due to an error")
					end
				end)
			end
			
			local function v26(p1, p2)
				-- upvalues: NewResult (upval), Default (upval)
				if p1 ~= nil then
					if p2 then
						NewResult:info("UGC audio focus request granted, preparing to undeafen.")
						Default:MuteAll(false, "AudioFocusManagement UGC")
						Default:ShowVoiceUI()
						
						return
					end
					NewResult:info("UGC audio focus requested denied, preparing to deafen.")
					Default:MuteAll(true, "AudioFocusManagement UGC")
					Default:HideVoiceUI()
				end
			end
			
			local function v27(p1, IsConnectedToPublicVoice1) --[[ Line: 163 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: Flag2 (upval), Flag (upval), v26 (copy)
				if not Flag2 then
					performVoiceOperationWhenReady(function()
						-- upvalues: Flag (upval), v26 (upval), p1 (copy), IsConnectedToPublicVoice1 (copy)
						if not Flag then
							v26(p1, IsConnectedToPublicVoice1)
						end
					end)
					Flag2 = true
				end
			end
			
			NewResult:info("UGC requestAudioFocusWithPromise - id: {} - priority: {}", ContextId, FocusPriority)
			PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
				-- upvalues: Result (copy), ContextId (copy), FocusPriority (copy), NewResult (upval)
				local Success, Result1 = pcall(Result.RequestFocus, Result, ContextId, FocusPriority)
				
				if Success then
					NewResult:info("UGC requestAudioFocusWithPromise - focusGranted: {}", Result1)
					Callback(Result1)
				else
					NewResult:info("UGC requestAudioFocusWithPromise - rejected")
					Callback1("Failed to call RequestFocus due to an error")
				end
			end):andThen(function(Result)
				-- upvalues: Default (upval), Flag4 (upval), Flag2 (upval), Flag (upval), v26 (copy), v27 (copy)
				Default.muteChanged.Event:Connect(function(p1)
					-- upvalues: Flag4 (upval), Result (copy), Flag2 (upval), Flag (upval), v26 (upval), v27 (upval)
					if Flag4 then
						local IsConnectedToPublicVoice1 = isConnectedToPublicVoice()
						v27(p1, IsConnectedToPublicVoice1)
					else
						v27(p1, Result)
						Flag4 = true
					end
				end)
			end):catch(function()
				-- upvalues: NewResult (upval)
				NewResult:info("[UGC] Error requesting focus inside UGCdatamodel")
			end)
		end
	end
	
	local CanUseServiceResult = Default.canUseServiceResult
	
	if CanUseServiceResult then
		initializeAFM()
	elseif CanUseServiceResult == nil then
		if FixJoinVoiceDelayedAFMInit then
			Default:subscribe("OnVoiceChatServiceInitialized", function()
				-- upvalues: Flag3 (ref)
				if Flag3 then
					initializeAFM()
					Flag3 = false
				end
			end)
		end
		Default:subscribe("OnCanUseServiceResult", function(p1)
			-- upvalues: FixJoinVoiceDelayedAFMInit (copy), Flag3 (ref), NewResult (copy)
			if p1 then
				initializeAFM()
				
				return
			end
			if FixJoinVoiceDelayedAFMInit then
				Flag3 = true
			end
			NewResult:info("VCSM cannot be used [CEV ExperienceAudioFocusBinder]")
		end)
	else
		NewResult:info("VCSM cannot be used [CEV ExperienceAudioFocusBinder]")
	end
else
	Default:asyncInit():andThen(function()
		-- upvalues: Constants (copy), Default (copy), NewResult (copy), PromiseModule (copy)
		local Success, Result = pcall(function()
			return game:GetService("AudioFocusService")
		end)
		
		if Success and Result then
			local ContextId = Constants.AUDIO_FOCUS_MANAGEMENT.UGC.CONTEXT_ID
			local FocusPriority = Constants.AUDIO_FOCUS_MANAGEMENT.UGC.FOCUS_PRIORITY
			Result:RegisterContextIdFromLua(ContextId)
			
			local function v35() --[[ Line: 229 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Default (upval)
				Default:MuteAll(true, "AudioFocusManagement UGC")
				
				if not Default.localMuted then
					Default:ToggleMic("AudioFocusManagement - UGC deafenAll")
				end
				Default:HideVoiceUI()
			end
			
			local function v36() --[[ Line: 239 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Default (upval)
				Default:MuteAll(false, "AudioFocusManagement UGC")
				
				if not Default.localMuted then
					Default:ToggleMic("AudioFocusManagement - UGC undeafenAll")
				end
				Default:ShowVoiceUI()
			end
			
			Result.OnDeafenVoiceAudio:Connect(function(ContextId1)
				-- upvalues: ContextId (copy), NewResult (upval), Default (upval), v35 (copy)
				if ContextId1 == ContextId then
					NewResult:info("UGC OnDeafenVoiceAudio fired" .. ContextId1)
					v35()
				end
			end)
			Result.OnUndeafenVoiceAudio:Connect(function(ContextId1)
				-- upvalues: ContextId (copy), NewResult (upval), Default (upval), v36 (copy)
				if ContextId1 == ContextId then
					NewResult:info("UGC OnUndeafenVoiceAudio fired" .. ContextId1)
					v36()
				end
			end)
			
			local function _(p1, p2)
				-- upvalues: PromiseModule (upval), Result (copy)
				return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
					-- upvalues: Result (upval), p1 (copy), p2 (copy)
					local Success, Result1 = pcall(Result.RequestFocus, Result, p1, p2)
					
					if Success then
						Callback(Result1)
					else
						Callback1("Failed to call RequestFocus due to an error")
					end
				end)
			end
			
			PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
				-- upvalues: Result (copy), ContextId (copy), FocusPriority (copy)
				local Success, Result1 = pcall(Result.RequestFocus, Result, ContextId, FocusPriority)
				
				if Success then
					Callback(Result1)
				else
					Callback1("Failed to call RequestFocus due to an error")
				end
			end):andThen(function(Result)
				-- upvalues: NewResult (upval), Default (upval)
				if Result then
					NewResult:info("UGC audio focus request granted, preparing to undeafen.")
					Default.muteChanged.Event:Once(function(p1)
						-- upvalues: Default (upval)
						if p1 ~= nil then
							Default:MuteAll(false, "AudioFocusManagement UGC")
						end
					end)
					Default:ShowVoiceUI()
				else
					NewResult:info("UGC audio focus requested denied, preparing to deafen.")
					Default.muteChanged.Event:Once(function(p1)
						-- upvalues: Default (upval)
						if p1 ~= nil then
							Default:MuteAll(true, "AudioFocusManagement UGC")
						end
					end)
					Default:HideVoiceUI()
				end
			end):catch(function()
				-- upvalues: NewResult (upval)
				NewResult:info("[UGC] Error requesting focus inside UGCdatamodel")
			end)
		end
	end):catch(function()
		-- upvalues: NewResult (copy)
		NewResult:info("VCSM was not initialized [CEV ExperienceAudioFocusBinder]")
	end)
end