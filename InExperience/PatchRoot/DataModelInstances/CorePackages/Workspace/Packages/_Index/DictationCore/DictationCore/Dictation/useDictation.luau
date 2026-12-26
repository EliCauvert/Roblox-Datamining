-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.4ms ]]

local DictationCore = script:FindFirstAncestor("DictationCore")
local Parent = DictationCore.Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local SharedFlagsModule = require(Parent.SharedFlags)
local FIntDictationTranscriptionTimeoutMs: number = SharedFlagsModule.FIntDictationTranscriptionTimeoutMs
local FFlagDictationTranscriptionFinished = SharedFlagsModule.FFlagDictationTranscriptionFinished
local DictationModeModule = require(script.Parent.DictationMode)
local DictationTriggerTypesModule = require(script.Parent.DictationTriggerTypes)
local FFlagDictationSharedMicModule = require(DictationCore.Flags.FFlagDictationSharedMic)
local FFlagDictationSendUsageTypeModule = require(DictationCore.Flags.FFlagDictationSendUsageType)
local FFlagDictationExplicitFinishModule = require(DictationCore.Flags.FFlagDictationExplicitFinish)
local FFlagDictationMaxRecordingSecondsModule = require(DictationCore.Flags.FFlagDictationMaxRecordingSeconds)
local GetMicStoreModule = require(DictationCore.Stores.GetMicStore)
local UseDictationAudioPipelineModule = require(script.Parent.useDictationAudioPipeline)
local RequestMicPermissionModule = require(script.Parent.requestMicPermission)
local RequestMicPermissionFunction = RequestMicPermissionModule.requestMicPermission
local PermissionStatus = RequestMicPermissionModule.PermissionStatus
local CreateSignalFunction = SignalsModule.createSignal
local UseSignalBindingFunction = SignalsReactModule.useSignalBinding
local DictationStateModule = require(script.Parent.DictationState)
local DictationErrorReasonModule = require(script.Parent.DictationErrorReason)
local Methods = {
	debug = function() end,
	warning = function() end
}
local Delay = FIntDictationTranscriptionTimeoutMs / 1000
local Data = { duration = 10, easingStyle = Enum.EasingStyle.Linear }

local function getMaxRecordingSeconds(p1): number
	if p1 ~= nil and p1.maxRecordingSeconds ~= nil then
		local FlooredMaxRecordingSeconds = math.floor(p1.maxRecordingSeconds)
		
		if FlooredMaxRecordingSeconds > 0 then
			return FlooredMaxRecordingSeconds
		end
	end
	return 10
end

local function formatTime(A: number): string
	return string.format("%d:%02d", math.floor(A / 60), A % 60)
end

local function getSessionUsageType(Current) --[[ Line: 175 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagDictationSendUsageTypeModule (copy)
	return if FFlagDictationSendUsageTypeModule and Current ~= nil then Current.usageType else nil
end

local function safeCancelThread(UseRefResult) --[[ Line: 182 | Recovered 8 calls inlined by the compiler ]]
	if UseRefResult.current then
		pcall(task.cancel, UseRefResult.current)
		UseRefResult.current = nil
	end
end

local function startCountdownTimer(UseRefResult, Callback, p1) --[[ Line: 189 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagDictationMaxRecordingSecondsModule (copy), safeCancelThread (copy)
	safeCancelThread(UseRefResult)
	local v1 = if FFlagDictationMaxRecordingSecondsModule and p1 ~= nil then p1 else 10
	UseRefResult.current = task.spawn(function()
		-- upvalues: v1 (copy), Callback (copy)
		for i = 1, v1 do
			task.wait(1)
			Callback(v1 - i)
		end
	end)
end

return {
	DEFAULT_MAX_RECORDING_SECONDS = 10,
	useDictation = function(Current)
		-- upvalues: ReactModule (copy), CreateSignalFunction (copy), DictationStateModule (copy), GetMicStoreModule (copy), UseDictationAudioPipelineModule (copy), ReactOtterModule (copy), UseSignalBindingFunction (copy), Methods (copy), FFlagDictationTranscriptionFinished (copy), FFlagDictationMaxRecordingSecondsModule (copy), FFlagDictationSharedMicModule (copy), DictationTriggerTypesModule (copy), FFlagDictationExplicitFinishModule (copy), Delay (copy), DictationErrorReasonModule (copy), DictationModeModule (copy), FFlagDictationSendUsageTypeModule (copy), Data (copy), RequestMicPermissionFunction (copy), PermissionStatus (copy), formatTime (copy), safeCancelThread (copy), getSessionUsageType (copy), startCountdownTimer (copy)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: CreateSignalFunction (upval), DictationStateModule (upval)
			local Signal, Signal2 = CreateSignalFunction(DictationStateModule.Idle)
			
			return { get = Signal, set = Signal2 }
		end, {})
		local GetFunction = UseMemoResult.get
		local SetFunction = UseMemoResult.set
		local MicStoreModule = GetMicStoreModule(false)
		local UseMemoResult1 = ReactModule.useMemo(function()
			-- upvalues: MicStoreModule (copy)
			return MicStoreModule.createHolderId()
		end, { MicStoreModule })
		local UseResult = ReactModule.useCallback(function(p2): boolean
			-- upvalues: MicStoreModule (copy), UseMemoResult1 (copy)
			local HolderId = MicStoreModule.getHolderId(p2)
			
			return HolderId ~= nil and HolderId ~= UseMemoResult1
		end, { MicStoreModule, UseMemoResult1 })
		local UseDictationAudioPipelineModuleResult = UseDictationAudioPipelineModule()
		local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
		local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
		local UseSignalBindingResult = UseSignalBindingFunction(function(p2): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p2) == DictationStateModule.Recording
		end)
		local UseSignalBindingResult1 = UseSignalBindingFunction(function(p2): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p2) == DictationStateModule.Transcribing
		end)
		local UseSignalBindingResult2 = UseSignalBindingFunction(function(p2): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			local GetResult = GetFunction(p2)
			
			return GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Transcribing
		end)
		local UseSignalBindingResult3 = UseSignalBindingFunction(function(p2): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p2) == DictationStateModule.Idle
		end)
		local UseSignalBindingResult4 = UseSignalBindingFunction(function(p2): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p2) ~= DictationStateModule.Recording
		end)
		local UseSignalBindingResult5 = UseSignalBindingFunction(function(p2): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p2) == DictationStateModule.Listening
		end)
		local UseSignalBindingResult6 = UseSignalBindingFunction(function(p2): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			local GetResult = GetFunction(p2)
			
			return GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Listening
		end)
		local UseRefResult = ReactModule.useRef(Current)
		UseRefResult.current = Current
		
		local function getLogger() --[[ Line: 259 | Recovered 13 calls inlined by the compiler ]]
			-- upvalues: UseRefResult (copy), Methods (upval)
			local Current = UseRefResult.current
			
			return if Current == nil then Methods else Current.logger or Methods
		end
		
		local UseRefResult1 = ReactModule.useRef(false)
		local UseRefResult2 = ReactModule.useRef(false)
		local UseRefResult3 = if FFlagDictationTranscriptionFinished then ReactModule.useRef(nil) else nil
		local UseRefResult4 = if FFlagDictationMaxRecordingSecondsModule then ReactModule.useRef(false) else nil
		local UseRefResult5 = if FFlagDictationMaxRecordingSecondsModule then ReactModule.useRef(nil) else nil
		local UseRefResult6 = ReactModule.useRef(nil)
		local UseRefResult7 = ReactModule.useRef(nil)
		local UseRefResult8 = ReactModule.useRef(0)
		local UseRefResult9 = ReactModule.useRef(nil)
		
		local function transitionTo(Idle)
			-- upvalues: GetFunction (copy), SetFunction (copy), FFlagDictationSharedMicModule (upval), DictationStateModule (upval), MicStoreModule (copy), UseMemoResult1 (copy), UseRefResult1 (copy), UseRefResult (copy)
			local GetResult = GetFunction(false)
			SetFunction(Idle)
			
			if not FFlagDictationSharedMicModule and Idle ~= DictationStateModule.Recording and Idle ~= DictationStateModule.Listening then
				MicStoreModule.drop(UseMemoResult1)
			end
			local IsIdleMatch: boolean = Idle == DictationStateModule.Recording or (Idle == DictationStateModule.Transcribing or Idle == DictationStateModule.Listening)
			
			if IsIdleMatch ~= UseRefResult1.current then
				UseRefResult1.current = IsIdleMatch
				local Current = UseRefResult.current
				
				if Current ~= nil and Current.onActivityChanged ~= nil then
					Current.onActivityChanged(IsIdleMatch)
				end
			end
			if Idle ~= GetResult then
				local Current = UseRefResult.current
				
				if Current ~= nil and Current.onStateChanged ~= nil then
					Current.onStateChanged(Idle)
				end
			end
		end
		
		local function fullCleanup(p2) --[[ Line: 329 | Recovered 8 calls inlined by the compiler ]]
			-- upvalues: UseDictationAudioPipelineModuleResult (copy), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), safeCancelThread (upval)
			UseDictationAudioPipelineModuleResult.stop(p2)
			safeCancelThread(UseRefResult7)
			safeCancelThread(UseRefResult6)
			UseAnimatedBindingResult2(ReactOtterModule.instant(0))
		end
		
		local function handleError(TranscriptionFailed, p2, Current)
			-- upvalues: UseRefResult (copy), Methods (upval), UseRefResult9 (copy), UseDictationAudioPipelineModuleResult (copy), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationStateModule (upval), FFlagDictationTranscriptionFinished (upval), fullCleanup (copy), getLogger (copy)
			getLogger():warning("Dictation: {} ({})", p2, TranscriptionFailed)
			local Mode = if UseRefResult9.current then UseRefResult9.current.mode else nil
			fullCleanup(nil)
			transitionTo(DictationStateModule.Idle)
			local Current1 = UseRefResult.current
			
			if Current1 ~= nil and Current1.onError ~= nil then
				if FFlagDictationTranscriptionFinished and Current ~= nil then
					Current1.onError(Mode, TranscriptionFailed, Current)
				else
					Current1.onError(Mode, TranscriptionFailed)
				end
			end
			UseRefResult9.current = nil
		end
		
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult8 (copy), UseRefResult7 (copy), UseRefResult6 (copy), FFlagDictationSharedMicModule (upval), MicStoreModule (copy), UseMemoResult1 (copy), GetFunction (copy), DictationStateModule (upval), UseRefResult (copy), safeCancelThread (upval)
			return function()
				-- upvalues: UseRefResult8 (upval), UseRefResult7 (upval), UseRefResult6 (upval), FFlagDictationSharedMicModule (upval), MicStoreModule (upval), UseMemoResult1 (upval), GetFunction (upval), DictationStateModule (upval), UseRefResult (upval), safeCancelThread (upval)
				UseRefResult8.current += 1
				safeCancelThread(UseRefResult7)
				safeCancelThread(UseRefResult6)
				if not FFlagDictationSharedMicModule then
					MicStoreModule.drop(UseMemoResult1)
				end
				if GetFunction(false) ~= DictationStateModule.Idle then
					local Current = UseRefResult.current
					
					if Current ~= nil and Current.onStateChanged ~= nil then
						Current.onStateChanged(DictationStateModule.Idle)
					end
				end
			end
		end, { GetFunction, MicStoreModule, UseMemoResult1 })
		
		local function emitRecordingStop(SafetyIntervention, Count, p2) --[[ Line: 377 | Recovered 8 calls inlined by the compiler ]]
			-- upvalues: UseRefResult9 (copy), UseRefResult (copy)
			local Current = UseRefResult9.current
			local Current1 = UseRefResult.current
			
			if Current1 ~= nil and Current1.onRecordingStop ~= nil and Current ~= nil and Current.startedAt ~= nil then
				Current1.onRecordingStop(Current.mode, SafetyIntervention, os.clock() - Current.startedAt, Count, p2)
			end
		end
		
		local UseRefResult10 = ReactModule.useRef(nil)
		local UseResult1 = ReactModule.useCallback(function(p2)
			-- upvalues: DictationTriggerTypesModule (upval), GetFunction (copy), FFlagDictationExplicitFinishModule (upval), UseRefResult8 (copy), UseDictationAudioPipelineModuleResult (copy), DictationStateModule (upval), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), UseRefResult9 (copy), UseRefResult (copy), Methods (upval), UseRefResult2 (copy), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (copy), Delay (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (copy), handleError (copy), DictationErrorReasonModule (upval), fullCleanup (copy), emitRecordingStop (copy), getLogger (copy), safeCancelThread (upval)
			local p3 = p2 or DictationTriggerTypesModule.UserManual
			local GetResult = GetFunction(false)
			
			if FFlagDictationExplicitFinishModule and p3 == DictationTriggerTypesModule.SafetyIntervention then
				UseRefResult8.current += 1
				UseDictationAudioPipelineModuleResult.discardPending()
				
				if GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Transcribing then return end
				fullCleanup(true)
				transitionTo(DictationStateModule.Idle)
				emitRecordingStop(p3, nil, nil)
				UseRefResult9.current = nil
			else
				local IsPMatch: boolean = FFlagDictationExplicitFinishModule and (GetResult == DictationStateModule.Listening and p3 == DictationTriggerTypesModule.UserManual)
				
				if GetResult == DictationStateModule.Listening and not IsPMatch then
					getLogger():debug("Dictation: exited continuous mode")
					fullCleanup(true)
					transitionTo(DictationStateModule.Idle)
					emitRecordingStop(p3, nil, nil)
					UseRefResult9.current = nil
				else
					if GetResult ~= DictationStateModule.Recording and not IsPMatch then return end
					safeCancelThread(UseRefResult7)
					safeCancelThread(UseRefResult6)
					if UseRefResult2.current then
						if FFlagDictationMaxRecordingSecondsModule and UseRefResult4.current and not IsPMatch then
							local Current = UseRefResult9.current
							local MinRecordingSeconds = if UseRefResult.current == nil then nil else UseRefResult.current.minRecordingSeconds
							
							if MinRecordingSeconds ~= nil and Current ~= nil and Current.startedAt ~= nil and os.clock() - Current.startedAt < MinRecordingSeconds then
								getLogger():debug("Dictation: recording too short, returning to idle")
								fullCleanup(true)
								transitionTo(DictationStateModule.Idle)
								emitRecordingStop(p3, nil, true)
								UseRefResult9.current = nil
								
								return
							end
						end
						if UseDictationAudioPipelineModuleResult.audioDeviceInputRef.current then
							UseDictationAudioPipelineModuleResult.audioDeviceInputRef.current.Muted = true
						end
						if FFlagDictationExplicitFinishModule and not UseDictationAudioPipelineModuleResult.finishInput() then
							getLogger():warning("Dictation: explicit finish unavailable, waiting for muted input to end speech")
						end
						if IsPMatch then
							UseDictationAudioPipelineModuleResult.drain(Delay)
							transitionTo(DictationStateModule.Idle)
							local Current = UseRefResult9.current
							local Current1 = UseRefResult.current
							
							if Current1 ~= nil and (Current1.onRecordingStop ~= nil and Current ~= nil and Current.startedAt ~= nil) then
								Current1.onRecordingStop(Current.mode, p3, os.clock() - Current.startedAt, nil, nil)
							end
							UseRefResult9.current = nil
						else
							local Current = FFlagDictationMaxRecordingSecondsModule and UseRefResult4.current
							local Current2 = if FFlagDictationTranscriptionFinished and not Current then UseRefResult3.current else nil
							
							if Current2 == nil then
								transitionTo(DictationStateModule.Transcribing)
								getLogger():debug("Dictation: stopped recording, waiting for transcription")
								emitRecordingStop(p3, nil, nil)
								UseRefResult7.current = task.delay(Delay, function()
									-- upvalues: handleError (upval), DictationErrorReasonModule (upval)
									handleError(DictationErrorReasonModule.TranscriptionFailed, "transcription timed out")
								end)
							else
								emitRecordingStop(p3, nil, nil)
								handleError(DictationErrorReasonModule.TranscriptionFailed, "transcription finished without text: " .. Current2, Current2)
							end
						end
					else
						getLogger():debug("Dictation: no voice activity, returning to idle")
						fullCleanup(nil)
						transitionTo(DictationStateModule.Idle)
						emitRecordingStop(p3, nil, nil)
						UseRefResult9.current = nil
					end
				end
			end
		end, { UseDictationAudioPipelineModuleResult, GetFunction })
		UseRefResult10.current = UseResult1
		local UseResult2 = ReactModule.useCallback(function()
			-- upvalues: GetFunction (copy), DictationStateModule (upval), UseRefResult10 (copy), DictationTriggerTypesModule (upval), UseRefResult8 (copy), UseRefResult9 (copy)
			local GetResult = GetFunction(false)
			
			if GetResult ~= DictationStateModule.Recording and GetResult ~= DictationStateModule.Listening then
				UseRefResult8.current += 1
				UseRefResult9.current = nil
			elseif UseRefResult10.current then
				UseRefResult10.current(DictationTriggerTypesModule.MicStolen)
			end
		end, { GetFunction })
		local UseResult3 = ReactModule.useCallback(function(Mode)
			-- upvalues: GetFunction (copy), DictationStateModule (upval), FFlagDictationSharedMicModule (upval), MicStoreModule (copy), UseMemoResult1 (copy), UseResult2 (copy), UseRefResult9 (copy), UseRefResult8 (copy), UseRefResult2 (copy), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (copy), FFlagDictationExplicitFinishModule (upval), UseRefResult (copy), UseRefResult5 (copy), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (copy), UseDictationAudioPipelineModuleResult (copy), Methods (upval), DictationTriggerTypesModule (upval), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationModeModule (upval), handleError (copy), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval), UseBindingResult2 (copy), Data (upval), UseRefResult10 (copy), RequestMicPermissionFunction (upval), PermissionStatus (upval), getLogger (copy), fullCleanup (copy), emitRecordingStop (copy), safeCancelThread (upval), getSessionUsageType (upval), startCountdownTimer (upval)
			if GetFunction(false) ~= DictationStateModule.Idle then return end
			if FFlagDictationSharedMicModule or MicStoreModule.hold(UseMemoResult1, UseResult2) then
				UseRefResult9.current = { mode = Mode }
				UseRefResult8.current += 1
				local Current = UseRefResult8.current
				
				local function doStartStandard()
					-- upvalues: UseRefResult2 (upval), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (upval), FFlagDictationExplicitFinishModule (upval), UseRefResult (upval), UseRefResult5 (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult9 (upval), UseRefResult3 (upval), UseDictationAudioPipelineModuleResult (upval), Methods (upval), GetFunction (upval), DictationStateModule (upval), DictationTriggerTypesModule (upval), UseRefResult7 (upval), UseRefResult6 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval), handleError (upval), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval), UseBindingResult2 (upval), Data (upval), UseRefResult10 (upval), getLogger (upval), fullCleanup (upval), emitRecordingStop (upval), safeCancelThread (upval), getSessionUsageType (upval), startCountdownTimer (upval)
					UseRefResult2.current = false
					
					if FFlagDictationMaxRecordingSecondsModule then
						UseRefResult4.current = FFlagDictationExplicitFinishModule and (UseRefResult.current ~= nil and UseRefResult.current.disableVoiceDetection == true)
						UseRefResult5.current = nil
					end
					local Current = if FFlagDictationTranscriptionFinished then UseRefResult9.current else nil
					
					if FFlagDictationTranscriptionFinished then
						UseRefResult3.current = nil
					end
					local Success, Result = pcall(function()
						-- upvalues: UseDictationAudioPipelineModuleResult (upval), UseRefResult (upval), Methods (upval), GetFunction (upval), DictationStateModule (upval), DictationTriggerTypesModule (upval), UseRefResult9 (upval), UseRefResult7 (upval), UseRefResult6 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval), UseRefResult2 (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (upval), Current (copy), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (upval), UseRefResult5 (upval), handleError (upval), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval), fullCleanup (upval), emitRecordingStop (upval), getLogger (upval), getSessionUsageType (upval)
						local Current1 = UseRefResult.current
						UseDictationAudioPipelineModuleResult.start({
							onTranscription = function(p2)
								-- upvalues: UseRefResult (upval), Methods (upval), GetFunction (upval), DictationStateModule (upval), DictationTriggerTypesModule (upval), UseRefResult9 (upval), UseDictationAudioPipelineModuleResult (upval), UseRefResult7 (upval), UseRefResult6 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval), fullCleanup (upval), emitRecordingStop (upval), getLogger (upval)
								getLogger():debug("Dictation: received transcription: {}", p2)
								
								if GetFunction(false) == DictationStateModule.Recording then
									local AutoPause = DictationTriggerTypesModule.AutoPause
									local CountP25 = #p2
									emitRecordingStop(AutoPause, CountP25, nil)
								end
								fullCleanup(nil)
								transitionTo(DictationStateModule.Idle)
								local Current = UseRefResult.current
								
								if Current ~= nil and Current.onTranscription ~= nil then
									Current.onTranscription(p2, DictationModeModule.Standard)
								end
								UseRefResult9.current = nil
							end,
							onSpeechStarted = function()
								-- upvalues: UseRefResult2 (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (upval)
								UseRefResult2.current = true
								
								if FFlagDictationTranscriptionFinished then
									UseRefResult3.current = nil
								end
							end,
							onTranscriptionFinished = if FFlagDictationTranscriptionFinished then function(Current1, p2)
								-- upvalues: UseRefResult9 (upval), Current (upval), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (upval), UseRefResult5 (upval), GetFunction (upval), DictationStateModule (upval), UseRefResult3 (upval), UseRefResult (upval), Methods (upval), UseDictationAudioPipelineModuleResult (upval), UseRefResult7 (upval), UseRefResult6 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), handleError (upval), DictationErrorReasonModule (upval), fullCleanup (upval), getLogger (upval)
								if UseRefResult9.current ~= Current or Current1 == "text" then return end
								local Current2 = FFlagDictationMaxRecordingSecondsModule and UseRefResult4.current
								
								if Current2 and Current1 ~= "empty" and UseRefResult5.current == nil then
									UseRefResult5.current = Current1
								end
								local GetResult = GetFunction(false)
								
								if GetResult == DictationStateModule.Recording then
									UseRefResult3.current = if p2 == 0 then Current1 else nil
									
									return
								end
								if GetResult == DictationStateModule.Transcribing and p2 == 0 then
									if Current1 == "empty" and Current2 and UseRefResult5.current == nil then
										getLogger():debug("Dictation: nothing was said, returning to idle")
										fullCleanup(nil)
										transitionTo(DictationStateModule.Idle)
										UseRefResult9.current = nil
										local Current4 = UseRefResult.current
										
										if Current4 ~= nil and Current4.onNoSpeech ~= nil then
											Current4.onNoSpeech()
										end
									else
										local Current3 = if Current2 then UseRefResult5.current else nil
										handleError(DictationErrorReasonModule.TranscriptionFailed, "transcription finished without text: " .. (Current3 or Current1), Current3 or Current1)
									end
								end
							end else nil,
							onError = function(p2)
								-- upvalues: handleError (upval), DictationErrorReasonModule (upval)
								handleError(DictationErrorReasonModule.TranscriptionFailed, p2)
							end
						}, {
							containerName = UseRefResult.current and UseRefResult.current.containerName,
							usageType = getSessionUsageType(Current1),
							disableVoiceDetection = if FFlagDictationMaxRecordingSecondsModule then UseRefResult.current and UseRefResult.current.disableVoiceDetection else nil
						})
					end)
					
					if not Success then
						handleError(DictationErrorReasonModule.Other, "failed to start recording: " .. tostring(Result))
						
						return
					end
					transitionTo(DictationStateModule.Recording)
					
					if UseRefResult9.current then
						UseRefResult9.current.startedAt = os.clock()
					end
					local Current1 = UseRefResult.current
					
					if Current1 and Current1.onRecordingStart then
						Current1.onRecordingStart(DictationModeModule.Standard, DictationTriggerTypesModule.UserManual)
					end
					local Delay = nil
					if FFlagDictationMaxRecordingSecondsModule then
						local Flag = false
						
						if Current1 == nil or Current1.maxRecordingSeconds == nil then
							Flag = true
						else
							local FlooredMaxRecordingSeconds = math.floor(Current1.maxRecordingSeconds)
							
							if FlooredMaxRecordingSeconds > 0 then
								Delay = FlooredMaxRecordingSeconds
							else
								Flag = true
							end
						end
						if Flag then
							Delay = 10
						end
					else
						Delay = 10
					end
					UseBindingResult2(Delay)
					UseAnimatedBindingResult2(ReactOtterModule.instant(1))
					task.defer(function()
						-- upvalues: UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), FFlagDictationMaxRecordingSecondsModule (upval), Delay (copy), Data (upval)
						UseAnimatedBindingResult2((ReactOtterModule.ease(0, if FFlagDictationMaxRecordingSecondsModule then { duration = Delay, easingStyle = Enum.EasingStyle.Linear } else Data)))
					end)
					getLogger():debug("Dictation: started recording")
					local Delay1 = if FFlagDictationMaxRecordingSecondsModule then Delay else nil
					startCountdownTimer(UseRefResult6, UseBindingResult2, Delay1)
					UseRefResult7.current = task.delay(Delay, function()
						-- upvalues: UseRefResult (upval), Methods (upval), UseRefResult10 (upval), DictationTriggerTypesModule (upval), getLogger (upval)
						getLogger():debug("Dictation: max recording time reached, stopping")
						
						if UseRefResult10.current then
							UseRefResult10.current(DictationTriggerTypesModule.TimeUp)
						end
					end)
				end
				
				local function doStartContinuous()
					-- upvalues: UseRefResult9 (upval), FFlagDictationExplicitFinishModule (upval), UseRefResult2 (upval), UseDictationAudioPipelineModuleResult (upval), UseRefResult (upval), Methods (upval), DictationModeModule (upval), handleError (upval), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval), transitionTo (upval), DictationStateModule (upval), DictationTriggerTypesModule (upval), getLogger (upval), getSessionUsageType (upval)
					local Current = UseRefResult9.current
					
					if FFlagDictationExplicitFinishModule then
						UseRefResult2.current = false
					end
					local Success, Result = pcall(function()
						-- upvalues: UseDictationAudioPipelineModuleResult (upval), UseRefResult (upval), Methods (upval), DictationModeModule (upval), FFlagDictationExplicitFinishModule (upval), UseRefResult9 (upval), Current (copy), UseRefResult2 (upval), handleError (upval), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval), getLogger (upval), getSessionUsageType (upval)
						local Current1 = UseRefResult.current
						UseDictationAudioPipelineModuleResult.start({
							onTranscription = function(p2)
								-- upvalues: UseRefResult (upval), Methods (upval), DictationModeModule (upval), getLogger (upval)
								getLogger():debug("Dictation: continuous utterance: {}", p2)
								local Current = UseRefResult.current
								
								if Current ~= nil and Current.onTranscription ~= nil then
									Current.onTranscription(p2, DictationModeModule.Continuous)
								end
							end,
							onSpeechStarted = function()
								-- upvalues: FFlagDictationExplicitFinishModule (upval), UseRefResult9 (upval), Current (upval), UseRefResult2 (upval), UseRefResult (upval), DictationModeModule (upval)
								if FFlagDictationExplicitFinishModule and UseRefResult9.current ~= Current then return end
								if FFlagDictationExplicitFinishModule then
									UseRefResult2.current = true
								end
								local Current1 = UseRefResult.current
								
								if Current1 ~= nil and Current1.onSpeechStarted ~= nil then
									Current1.onSpeechStarted(DictationModeModule.Continuous)
								end
							end,
							onError = function(p2)
								-- upvalues: FFlagDictationExplicitFinishModule (upval), UseRefResult9 (upval), Current (upval), handleError (upval), DictationErrorReasonModule (upval)
								if not FFlagDictationExplicitFinishModule or UseRefResult9.current == Current then
									handleError(DictationErrorReasonModule.TranscriptionFailed, p2)
								end
							end
						}, {
							continuous = true,
							containerName = UseRefResult.current and UseRefResult.current.containerName,
							usageType = getSessionUsageType(Current1)
						})
					end)
					
					if not Success then
						handleError(DictationErrorReasonModule.Other, "failed to enter continuous mode: " .. tostring(Result))
						
						return
					end
					transitionTo(DictationStateModule.Listening)
					
					if UseRefResult9.current then
						UseRefResult9.current.startedAt = os.clock()
					end
					local Current1 = UseRefResult.current
					
					if Current1 and Current1.onRecordingStart then
						Current1.onRecordingStart(DictationModeModule.Continuous, DictationTriggerTypesModule.UserManual)
					end
					getLogger():debug("Dictation: entered continuous mode")
				end
				
				local function isStalePermissionRequest(): boolean --[[ Line: 727 | Recovered 1 call inlined by the compiler ]]
					-- upvalues: UseRefResult8 (upval), Current (copy)
					return UseRefResult8.current ~= Current
				end
				
				RequestMicPermissionFunction():andThen(function(Result)
					-- upvalues: UseRefResult8 (upval), Current (copy), UseRefResult (upval), Mode (copy), PermissionStatus (upval), handleError (upval), DictationErrorReasonModule (upval), DictationModeModule (upval), doStartContinuous (copy), doStartStandard (copy), isStalePermissionRequest (copy)
					if isStalePermissionRequest() then return end
					local Current1 = UseRefResult.current
					
					if Current1 ~= nil and Current1.onPermissionResolved ~= nil then
						Current1.onPermissionResolved(Result.status, Mode)
					end
					if Result.status == PermissionStatus.Denied then
						handleError(DictationErrorReasonModule.PermissionDenied, if Result.error then "microphone permission denied: " .. Result.error else "microphone permission denied")
						
						return
					end
					if Mode == DictationModeModule.Continuous then
						doStartContinuous()
					else
						doStartStandard()
					end
				end):catch(function(Err)
					-- upvalues: UseRefResult8 (upval), Current (copy), handleError (upval), DictationErrorReasonModule (upval)
					if UseRefResult8.current == Current then
						handleError(DictationErrorReasonModule.PermissionDenied, "mic permission request failed: " .. tostring(Err))
					end
				end)
			end
		end, {
			UseDictationAudioPipelineModuleResult,
			GetFunction,
			MicStoreModule,
			UseMemoResult1,
			UseResult2
		})
		local UseResult4 = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), Methods (upval), UseRefResult8 (copy), UseDictationAudioPipelineModuleResult (copy), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationStateModule (upval), DictationTriggerTypesModule (upval), UseRefResult9 (copy), fullCleanup (copy), emitRecordingStop (copy), getLogger (copy)
			getLogger():debug("Dictation: cancelled")
			UseRefResult8.current += 1
			fullCleanup(true)
			transitionTo(DictationStateModule.Idle)
			local UserManual = DictationTriggerTypesModule.UserManual
			emitRecordingStop(UserManual, nil, nil)
			UseRefResult9.current = nil
		end, {})
		local MapResult = UseBindingResult:map(function(p2)
			-- upvalues: formatTime (upval)
			return formatTime(p2)
		end)
		
		return {
			getDictationState = GetFunction,
			getIsMicInUseElsewhere = UseResult,
			startDictation = UseResult3,
			stopDictation = UseResult1,
			cancel = UseResult4,
			audioDeviceInput = UseDictationAudioPipelineModuleResult.audioDeviceInput,
			bindings = ReactModule.useMemo(function()
				-- upvalues: UseSignalBindingResult (copy), UseSignalBindingResult4 (copy), UseSignalBindingResult1 (copy), UseSignalBindingResult2 (copy), UseSignalBindingResult3 (copy), UseSignalBindingResult5 (copy), UseSignalBindingResult6 (copy), MapResult (copy), UseBindingResult (copy), UseAnimatedBindingResult (copy)
				return {
					isRecording = UseSignalBindingResult,
					isNotRecording = UseSignalBindingResult4,
					isTranscribing = UseSignalBindingResult1,
					isBusy = UseSignalBindingResult2,
					isIdle = UseSignalBindingResult3,
					isListening = UseSignalBindingResult5,
					isAudioActive = UseSignalBindingResult6,
					countdownText = MapResult,
					countdownSeconds = UseBindingResult,
					countdownProgress = UseAnimatedBindingResult
				}
			end, {
				MapResult, UseBindingResult, UseAnimatedBindingResult, UseSignalBindingResult6,
				UseSignalBindingResult2, UseSignalBindingResult3, UseSignalBindingResult5,
				UseSignalBindingResult4, UseSignalBindingResult, UseSignalBindingResult1
			})
		}
	end,
	DictationState = DictationStateModule,
	DictationErrorReason = DictationErrorReasonModule,
	formatTime = formatTime
}