-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.9ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local Dictation = require(Parent.ExpChatShared).Logger:new("ExpChat/Dictation")
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagExpChatDictationStateStore = SharedFlagsModule.FFlagExpChatDictationStateStore
local FIntDictationTranscriptionTimeoutMs: number = SharedFlagsModule.FIntDictationTranscriptionTimeoutMs
local FFlagDictationTranscriptionFinished = SharedFlagsModule.FFlagDictationTranscriptionFinished
local GetDictationStateStoreModule = require(ExpChat.Stores.GetDictationStateStore)
local DictationModeModule = require(script.Parent.DictationMode)
local DictationStateModule = require(script.Parent.DictationState)
local DictationAnalyticsModule = require(script.Parent.DictationAnalytics)
local FFlagExpChatDictationExplicitFinishModule = require(ExpChat.Flags.FFlagExpChatDictationExplicitFinish)
local UseDictationAudioPipelineModule = require(script.Parent.useDictationAudioPipeline)
local RequestMicPermissionModule = require(script.Parent.requestMicPermission)
local RequestMicPermissionFunction = RequestMicPermissionModule.requestMicPermission
local PermissionStatus = RequestMicPermissionModule.PermissionStatus
local CreateSignalFunction = SignalsModule.createSignal
local UseSignalBindingFunction = SignalsReactModule.useSignalBinding

local function publishDictationState(Idle) --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GetDictationStateStoreModule (copy)
	GetDictationStateStoreModule(false).setDictationState(Idle)
end

local DictationErrorReason = {
	PermissionDenied = "permission_denied",
	TranscriptionFailed = "transcription_failed",
	LanguageUnsupported = "language_unsupported",
	Other = "other"
}
local Delay = FIntDictationTranscriptionTimeoutMs / 1000
local Data = { duration = 10, easingStyle = Enum.EasingStyle.Linear }

local function formatTime(A: number): string
	return string.format("%d:%02d", math.floor(A / 60), A % 60)
end

local function safeCancelThread(UseRefResult) --[[ Line: 135 | Recovered 8 calls inlined by the compiler ]]
	if UseRefResult.current then
		pcall(task.cancel, UseRefResult.current)
		UseRefResult.current = nil
	end
end

local function startCountdownTimer(UseRefResult, Callback) --[[ Line: 142 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: safeCancelThread (copy)
	safeCancelThread(UseRefResult)
	UseRefResult.current = task.spawn(function()
		-- upvalues: Callback (copy)
		for i = 1, 10 do
			task.wait(1)
			Callback(10 - i)
		end
	end)
end

return {
	MAX_RECORDING_SECONDS = 10,
	useDictation = function(Current)
		-- upvalues: ReactModule (copy), CreateSignalFunction (copy), DictationStateModule (copy), UseDictationAudioPipelineModule (copy), ReactOtterModule (copy), UseSignalBindingFunction (copy), FFlagDictationTranscriptionFinished (copy), FFlagExpChatDictationStateStore (copy), GetDictationStateStoreModule (copy), Dictation (copy), DictationAnalyticsModule (copy), FFlagExpChatDictationExplicitFinishModule (copy), Delay (copy), DictationErrorReason (copy), DictationModeModule (copy), Data (copy), RequestMicPermissionFunction (copy), PermissionStatus (copy), formatTime (copy), publishDictationState (copy), safeCancelThread (copy), startCountdownTimer (copy)
		local UseMemoResult = ReactModule.useMemo(function()
			-- upvalues: CreateSignalFunction (upval), DictationStateModule (upval)
			local Signal, Signal2 = CreateSignalFunction(DictationStateModule.Idle)
			
			return { get = Signal, set = Signal2 }
		end, {})
		local GetFunction = UseMemoResult.get
		local SetFunction = UseMemoResult.set
		local UseDictationAudioPipelineModuleResult = UseDictationAudioPipelineModule()
		local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
		local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
		local UseSignalBindingResult = UseSignalBindingFunction(function(p1): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p1) == DictationStateModule.Recording
		end)
		local UseSignalBindingResult1 = UseSignalBindingFunction(function(p1): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p1) == DictationStateModule.Transcribing
		end)
		local UseSignalBindingResult2 = UseSignalBindingFunction(function(p1): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			local GetResult = GetFunction(p1)
			
			return GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Transcribing
		end)
		local UseSignalBindingResult3 = UseSignalBindingFunction(function(p1): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p1) == DictationStateModule.Idle
		end)
		local UseSignalBindingResult4 = UseSignalBindingFunction(function(p1): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p1) ~= DictationStateModule.Recording
		end)
		local UseSignalBindingResult5 = UseSignalBindingFunction(function(p1): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p1) == DictationStateModule.Listening
		end)
		local UseSignalBindingResult6 = UseSignalBindingFunction(function(p1): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			local GetResult = GetFunction(p1)
			
			return GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Listening
		end)
		local UseRefResult = ReactModule.useRef(Current)
		UseRefResult.current = Current
		local UseRefResult1 = ReactModule.useRef(false)
		local UseRefResult2 = ReactModule.useRef(false)
		local UseRefResult3 = if FFlagDictationTranscriptionFinished then ReactModule.useRef(nil) else nil
		local UseRefResult4 = ReactModule.useRef(nil)
		local UseRefResult5 = ReactModule.useRef(nil)
		local UseRefResult6 = ReactModule.useRef(0)
		local UseRefResult7 = ReactModule.useRef(nil)
		
		local function transitionTo(Idle)
			-- upvalues: GetFunction (copy), SetFunction (copy), DictationStateModule (upval), UseRefResult1 (copy), UseRefResult (copy), FFlagExpChatDictationStateStore (upval), GetDictationStateStoreModule (upval), publishDictationState (upval)
			local GetResult = GetFunction(false)
			SetFunction(Idle)
			local IsIdleMatch: boolean = Idle == DictationStateModule.Recording or (Idle == DictationStateModule.Transcribing or Idle == DictationStateModule.Listening)
			
			if IsIdleMatch ~= UseRefResult1.current then
				UseRefResult1.current = IsIdleMatch
				local Current = UseRefResult.current
				
				if Current ~= nil and Current.onActivityChanged ~= nil then
					Current.onActivityChanged(IsIdleMatch)
				end
			end
			if Idle ~= GetResult then
				if FFlagExpChatDictationStateStore then
					publishDictationState(Idle)
				end
				local Current = UseRefResult.current
				
				if Current ~= nil and Current.onStateChanged ~= nil then
					Current.onStateChanged(Idle)
				end
			end
		end
		
		local function fullCleanup(p1) --[[ Line: 245 | Recovered 6 calls inlined by the compiler ]]
			-- upvalues: UseDictationAudioPipelineModuleResult (copy), UseRefResult5 (copy), UseRefResult4 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), safeCancelThread (upval)
			UseDictationAudioPipelineModuleResult.stop(p1)
			safeCancelThread(UseRefResult5)
			safeCancelThread(UseRefResult4)
			UseAnimatedBindingResult2(ReactOtterModule.instant(0))
		end
		
		local function handleError(TranscriptionFailed, p1, Current)
			-- upvalues: Dictation (upval), UseRefResult7 (copy), UseDictationAudioPipelineModuleResult (copy), UseRefResult5 (copy), UseRefResult4 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationStateModule (upval), UseRefResult (copy), FFlagDictationTranscriptionFinished (upval), fullCleanup (copy)
			Dictation:warning("Dictation: {} ({})", p1, TranscriptionFailed)
			local Mode = UseRefResult7.current and UseRefResult7.current.mode or nil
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
			UseRefResult7.current = nil
		end
		
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult6 (copy), UseRefResult5 (copy), UseRefResult4 (copy), GetFunction (copy), DictationStateModule (upval), FFlagExpChatDictationStateStore (upval), GetDictationStateStoreModule (upval), UseRefResult (copy), safeCancelThread (upval), publishDictationState (upval)
			return function()
				-- upvalues: UseRefResult6 (upval), UseRefResult5 (upval), UseRefResult4 (upval), GetFunction (upval), DictationStateModule (upval), FFlagExpChatDictationStateStore (upval), GetDictationStateStoreModule (upval), UseRefResult (upval), safeCancelThread (upval), publishDictationState (upval)
				UseRefResult6.current += 1
				safeCancelThread(UseRefResult5)
				safeCancelThread(UseRefResult4)
				if GetFunction(false) ~= DictationStateModule.Idle then
					if FFlagExpChatDictationStateStore then
						publishDictationState(DictationStateModule.Idle)
					end
					local Current = UseRefResult.current
					
					if Current ~= nil and Current.onStateChanged ~= nil then
						Current.onStateChanged(DictationStateModule.Idle)
					end
				end
			end
		end, { GetFunction })
		
		local function emitRecordingStop(SafetyIntervention, Count) --[[ Line: 293 | Recovered 8 calls inlined by the compiler ]]
			-- upvalues: UseRefResult7 (copy), UseRefResult (copy)
			local Current = UseRefResult7.current
			local Current1 = UseRefResult.current
			
			if Current1 ~= nil and Current1.onRecordingStop ~= nil and Current ~= nil and Current.startedAt ~= nil then
				Current1.onRecordingStop(Current.mode, SafetyIntervention, os.clock() - Current.startedAt, Count)
			end
		end
		
		local UseRefResult8 = ReactModule.useRef(nil)
		local UseResult = ReactModule.useCallback(function(p1)
			-- upvalues: DictationAnalyticsModule (upval), GetFunction (copy), FFlagExpChatDictationExplicitFinishModule (upval), UseRefResult6 (copy), UseDictationAudioPipelineModuleResult (copy), DictationStateModule (upval), UseRefResult5 (copy), UseRefResult4 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), UseRefResult7 (copy), UseRefResult (copy), Dictation (upval), UseRefResult2 (copy), Delay (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (copy), handleError (copy), DictationErrorReason (upval), fullCleanup (copy), emitRecordingStop (copy), safeCancelThread (upval)
			local p2 = p1 or DictationAnalyticsModule.TriggerTypes.UserManual
			local GetResult = GetFunction(false)
			
			if FFlagExpChatDictationExplicitFinishModule and p2 == DictationAnalyticsModule.TriggerTypes.SafetyIntervention then
				UseRefResult6.current += 1
				UseDictationAudioPipelineModuleResult.discardPending()
				
				if GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Transcribing then return end
				fullCleanup(true)
				transitionTo(DictationStateModule.Idle)
				emitRecordingStop(p2, nil)
				UseRefResult7.current = nil
			else
				local IsPMatch: boolean = FFlagExpChatDictationExplicitFinishModule and (GetResult == DictationStateModule.Listening and p2 == DictationAnalyticsModule.TriggerTypes.UserManual)
				
				if GetResult == DictationStateModule.Listening and not IsPMatch then
					Dictation:debug("Dictation: exited continuous mode")
					fullCleanup(true)
					transitionTo(DictationStateModule.Idle)
					emitRecordingStop(p2, nil)
					UseRefResult7.current = nil
				else
					if GetResult ~= DictationStateModule.Recording and not IsPMatch then return end
					safeCancelThread(UseRefResult5)
					safeCancelThread(UseRefResult4)
					if UseRefResult2.current then
						if UseDictationAudioPipelineModuleResult.audioDeviceInputRef.current then
							UseDictationAudioPipelineModuleResult.audioDeviceInputRef.current.Muted = true
						end
						if FFlagExpChatDictationExplicitFinishModule and not UseDictationAudioPipelineModuleResult.finishInput() then
							Dictation:warning("Dictation: explicit finish unavailable, waiting for muted input to end speech")
						end
						if IsPMatch then
							UseDictationAudioPipelineModuleResult.drain(Delay)
							transitionTo(DictationStateModule.Idle)
							emitRecordingStop(p2, nil)
							UseRefResult7.current = nil
						else
							local Current = if FFlagDictationTranscriptionFinished then UseRefResult3.current else nil
							
							if Current == nil then
								transitionTo(DictationStateModule.Transcribing)
								Dictation:debug("Dictation: stopped recording, waiting for transcription")
								emitRecordingStop(p2, nil)
								UseRefResult5.current = task.delay(Delay, function()
									-- upvalues: handleError (upval), DictationErrorReason (upval)
									handleError(DictationErrorReason.TranscriptionFailed, "transcription timed out")
								end)
							else
								emitRecordingStop(p2, nil)
								handleError(DictationErrorReason.TranscriptionFailed, "transcription finished without text: " .. Current, Current)
							end
						end
					else
						Dictation:debug("Dictation: no voice activity, returning to idle")
						fullCleanup(nil)
						transitionTo(DictationStateModule.Idle)
						emitRecordingStop(p2, nil)
						UseRefResult7.current = nil
					end
				end
			end
		end, { UseDictationAudioPipelineModuleResult, GetFunction })
		UseRefResult8.current = UseResult
		local UseResult1 = ReactModule.useCallback(function(Mode)
			-- upvalues: GetFunction (copy), DictationStateModule (upval), UseRefResult7 (copy), UseRefResult6 (copy), UseRefResult2 (copy), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (copy), UseDictationAudioPipelineModuleResult (copy), Dictation (upval), DictationAnalyticsModule (upval), UseRefResult (copy), UseRefResult5 (copy), UseRefResult4 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationModeModule (upval), handleError (copy), DictationErrorReason (upval), UseBindingResult2 (copy), Data (upval), UseRefResult8 (copy), FFlagExpChatDictationExplicitFinishModule (upval), RequestMicPermissionFunction (upval), PermissionStatus (upval), fullCleanup (copy), emitRecordingStop (copy), safeCancelThread (upval), startCountdownTimer (upval)
			if GetFunction(false) == DictationStateModule.Idle then
				UseRefResult7.current = { mode = Mode }
				UseRefResult6.current += 1
				local Current = UseRefResult6.current
				
				local function doStartStandard()
					-- upvalues: UseRefResult2 (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult7 (upval), UseRefResult3 (upval), UseDictationAudioPipelineModuleResult (upval), Dictation (upval), GetFunction (upval), DictationStateModule (upval), DictationAnalyticsModule (upval), UseRefResult (upval), UseRefResult5 (upval), UseRefResult4 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval), handleError (upval), DictationErrorReason (upval), UseBindingResult2 (upval), Data (upval), UseRefResult8 (upval), fullCleanup (upval), emitRecordingStop (upval), safeCancelThread (upval), startCountdownTimer (upval)
					UseRefResult2.current = false
					local Current = if FFlagDictationTranscriptionFinished then UseRefResult7.current else nil
					
					if FFlagDictationTranscriptionFinished then
						UseRefResult3.current = nil
					end
					local Success, Result = pcall(function()
						-- upvalues: UseDictationAudioPipelineModuleResult (upval), Dictation (upval), GetFunction (upval), DictationStateModule (upval), DictationAnalyticsModule (upval), UseRefResult7 (upval), UseRefResult (upval), UseRefResult5 (upval), UseRefResult4 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval), UseRefResult2 (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (upval), Current (copy), handleError (upval), DictationErrorReason (upval), fullCleanup (upval), emitRecordingStop (upval)
						UseDictationAudioPipelineModuleResult.start({
							onTranscription = function(p1)
								-- upvalues: Dictation (upval), GetFunction (upval), DictationStateModule (upval), DictationAnalyticsModule (upval), UseRefResult7 (upval), UseRefResult (upval), UseDictationAudioPipelineModuleResult (upval), UseRefResult5 (upval), UseRefResult4 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval), fullCleanup (upval), emitRecordingStop (upval)
								Dictation:debug("Dictation: received transcription: {}", p1)
								
								if GetFunction(false) == DictationStateModule.Recording then
									local AutoPause = DictationAnalyticsModule.TriggerTypes.AutoPause
									local CountP21 = #p1
									emitRecordingStop(AutoPause, CountP21)
								end
								fullCleanup(nil)
								transitionTo(DictationStateModule.Idle)
								local Current = UseRefResult.current
								
								if Current ~= nil and Current.onTranscription ~= nil then
									Current.onTranscription(p1, DictationModeModule.Standard)
								end
								UseRefResult7.current = nil
							end,
							onSpeechStarted = function()
								-- upvalues: UseRefResult2 (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (upval)
								UseRefResult2.current = true
								
								if FFlagDictationTranscriptionFinished then
									UseRefResult3.current = nil
								end
							end,
							onTranscriptionFinished = if FFlagDictationTranscriptionFinished then function(Text, p1)
								-- upvalues: UseRefResult7 (upval), Current (upval), GetFunction (upval), DictationStateModule (upval), UseRefResult3 (upval), handleError (upval), DictationErrorReason (upval)
								if UseRefResult7.current ~= Current or Text == "text" then return end
								local GetResult = GetFunction(false)
								
								if GetResult == DictationStateModule.Recording then
									UseRefResult3.current = if p1 == 0 then Text else nil
									
									return
								end
								if GetResult == DictationStateModule.Transcribing and p1 == 0 then
									handleError(DictationErrorReason.TranscriptionFailed, "transcription finished without text: " .. Text, Text)
								end
							end else nil,
							onError = function(p1)
								-- upvalues: handleError (upval), DictationErrorReason (upval)
								handleError(DictationErrorReason.TranscriptionFailed, p1)
							end
						})
					end)
					
					if not Success then
						handleError(DictationErrorReason.Other, "failed to start recording: " .. tostring(Result))
						
						return
					end
					transitionTo(DictationStateModule.Recording)
					
					if UseRefResult7.current then
						UseRefResult7.current.startedAt = os.clock()
					end
					local Current1 = UseRefResult.current
					
					if Current1 and Current1.onRecordingStart then
						Current1.onRecordingStart(DictationModeModule.Standard, DictationAnalyticsModule.TriggerTypes.UserManual)
					end
					UseBindingResult2(10)
					UseAnimatedBindingResult2(ReactOtterModule.instant(1))
					task.defer(function()
						-- upvalues: UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), Data (upval)
						UseAnimatedBindingResult2(ReactOtterModule.ease(0, Data))
					end)
					Dictation:debug("Dictation: started recording")
					startCountdownTimer(UseRefResult4, UseBindingResult2)
					UseRefResult5.current = task.delay(10, function()
						-- upvalues: Dictation (upval), UseRefResult8 (upval), DictationAnalyticsModule (upval)
						Dictation:debug("Dictation: max recording time reached, stopping")
						
						if UseRefResult8.current then
							UseRefResult8.current(DictationAnalyticsModule.TriggerTypes.TimeUp)
						end
					end)
				end
				
				local function doStartContinuous()
					-- upvalues: UseRefResult7 (upval), FFlagExpChatDictationExplicitFinishModule (upval), UseRefResult2 (upval), UseDictationAudioPipelineModuleResult (upval), Dictation (upval), UseRefResult (upval), DictationModeModule (upval), handleError (upval), DictationErrorReason (upval), transitionTo (upval), DictationStateModule (upval), DictationAnalyticsModule (upval)
					local Current = UseRefResult7.current
					
					if FFlagExpChatDictationExplicitFinishModule then
						UseRefResult2.current = false
					end
					local Success, Result = pcall(function()
						-- upvalues: UseDictationAudioPipelineModuleResult (upval), Dictation (upval), UseRefResult (upval), DictationModeModule (upval), FFlagExpChatDictationExplicitFinishModule (upval), UseRefResult7 (upval), Current (copy), UseRefResult2 (upval), handleError (upval), DictationErrorReason (upval)
						UseDictationAudioPipelineModuleResult.start({
							onTranscription = function(p1)
								-- upvalues: Dictation (upval), UseRefResult (upval), DictationModeModule (upval)
								Dictation:debug("Dictation: continuous utterance: {}", p1)
								local Current = UseRefResult.current
								
								if Current ~= nil and Current.onTranscription ~= nil then
									Current.onTranscription(p1, DictationModeModule.Continuous)
								end
							end,
							onSpeechStarted = function()
								-- upvalues: FFlagExpChatDictationExplicitFinishModule (upval), UseRefResult7 (upval), Current (upval), UseRefResult2 (upval), UseRefResult (upval), DictationModeModule (upval)
								if FFlagExpChatDictationExplicitFinishModule and UseRefResult7.current ~= Current then return end
								if FFlagExpChatDictationExplicitFinishModule then
									UseRefResult2.current = true
								end
								local Current1 = UseRefResult.current
								
								if Current1 ~= nil and Current1.onSpeechStarted ~= nil then
									Current1.onSpeechStarted(DictationModeModule.Continuous)
								end
							end,
							onError = function(p1)
								-- upvalues: FFlagExpChatDictationExplicitFinishModule (upval), UseRefResult7 (upval), Current (upval), handleError (upval), DictationErrorReason (upval)
								if not FFlagExpChatDictationExplicitFinishModule or UseRefResult7.current == Current then
									handleError(DictationErrorReason.TranscriptionFailed, p1)
								end
							end
						}, { continuous = true })
					end)
					
					if not Success then
						handleError(DictationErrorReason.Other, "failed to enter continuous mode: " .. tostring(Result))
						
						return
					end
					transitionTo(DictationStateModule.Listening)
					
					if UseRefResult7.current then
						UseRefResult7.current.startedAt = os.clock()
					end
					local Current1 = UseRefResult.current
					
					if Current1 and Current1.onRecordingStart then
						Current1.onRecordingStart(DictationModeModule.Continuous, DictationAnalyticsModule.TriggerTypes.UserManual)
					end
					Dictation:debug("Dictation: entered continuous mode")
				end
				
				local function isStalePermissionRequest(): boolean --[[ Line: 547 | Recovered 1 call inlined by the compiler ]]
					-- upvalues: UseRefResult6 (upval), Current (copy)
					return UseRefResult6.current ~= Current
				end
				
				RequestMicPermissionFunction():andThen(function(Result)
					-- upvalues: UseRefResult6 (upval), Current (copy), UseRefResult (upval), Mode (copy), PermissionStatus (upval), handleError (upval), DictationErrorReason (upval), DictationModeModule (upval), doStartContinuous (copy), doStartStandard (copy), isStalePermissionRequest (copy)
					if isStalePermissionRequest() then return end
					local Current1 = UseRefResult.current
					
					if Current1 ~= nil and Current1.onPermissionResolved ~= nil then
						Current1.onPermissionResolved(Result.status, Mode)
					end
					if Result.status == PermissionStatus.Denied then
						handleError(DictationErrorReason.PermissionDenied, if Result.error then "microphone permission denied: " .. Result.error else "microphone permission denied")
						
						return
					end
					if Mode == DictationModeModule.Continuous then
						doStartContinuous()
					else
						doStartStandard()
					end
				end):catch(function(Err)
					-- upvalues: UseRefResult6 (upval), Current (copy), handleError (upval), DictationErrorReason (upval)
					if UseRefResult6.current == Current then
						handleError(DictationErrorReason.PermissionDenied, "mic permission request failed: " .. tostring(Err))
					end
				end)
			end
		end, { UseDictationAudioPipelineModuleResult, GetFunction })
		local UseResult2 = ReactModule.useCallback(function()
			-- upvalues: Dictation (upval), UseRefResult6 (copy), UseDictationAudioPipelineModuleResult (copy), UseRefResult5 (copy), UseRefResult4 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationStateModule (upval), DictationAnalyticsModule (upval), UseRefResult7 (copy), UseRefResult (copy), fullCleanup (copy), emitRecordingStop (copy)
			Dictation:debug("Dictation: cancelled")
			UseRefResult6.current += 1
			fullCleanup(true)
			transitionTo(DictationStateModule.Idle)
			local UserManual = DictationAnalyticsModule.TriggerTypes.UserManual
			emitRecordingStop(UserManual, nil)
			UseRefResult7.current = nil
		end, {})
		local MapResult = UseBindingResult:map(function(p1)
			-- upvalues: formatTime (upval)
			return formatTime(p1)
		end)
		
		return {
			getDictationState = GetFunction,
			startDictation = UseResult1,
			stopDictation = UseResult,
			cancel = UseResult2,
			audioDeviceInput = UseDictationAudioPipelineModuleResult.audioDeviceInput,
			bindings = ReactModule.useMemo(function()
				-- upvalues: UseSignalBindingResult (copy), UseSignalBindingResult4 (copy), UseSignalBindingResult1 (copy), UseSignalBindingResult2 (copy), UseSignalBindingResult3 (copy), UseSignalBindingResult5 (copy), UseSignalBindingResult6 (copy), MapResult (copy), UseAnimatedBindingResult (copy)
				return {
					isRecording = UseSignalBindingResult,
					isNotRecording = UseSignalBindingResult4,
					isTranscribing = UseSignalBindingResult1,
					isBusy = UseSignalBindingResult2,
					isIdle = UseSignalBindingResult3,
					isListening = UseSignalBindingResult5,
					isAudioActive = UseSignalBindingResult6,
					countdownText = MapResult,
					countdownProgress = UseAnimatedBindingResult
				}
			end, {
				MapResult, UseAnimatedBindingResult, UseSignalBindingResult6,
				UseSignalBindingResult2, UseSignalBindingResult3, UseSignalBindingResult5,
				UseSignalBindingResult4, UseSignalBindingResult, UseSignalBindingResult1
			})
		}
	end,
	DictationState = DictationStateModule,
	DictationErrorReason = DictationErrorReason,
	formatTime = formatTime
}