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
local config = {
	debug = function() end,
	warning = function() end
}
local Delay = FIntDictationTranscriptionTimeoutMs / 1000
local config1 = { duration = 10, easingStyle = Enum.EasingStyle.Linear }

local function _(p1): number
	if p1 ~= nil and p1.maxRecordingSeconds ~= nil then
		local Floored = math.floor(p1.maxRecordingSeconds)
		
		if Floored > 0 then
			return Floored
		end
	end
	return 10
end

local function formatTime(p1: number): string
	return string.format("%d:%02d", math.floor(p1 / 60), p1 % 60)
end

local _ = function(p1)
	-- upvalues: FFlagDictationSendUsageTypeModule (copy)
	return if FFlagDictationSendUsageTypeModule and p1 ~= nil then p1.usageType else nil
end

local _ = function(p1)
	if p1.current then
		pcall(task.cancel, p1.current)
		p1.current = nil
	end
end

local _ = function(p1, p2, p3)
	-- upvalues: FFlagDictationMaxRecordingSecondsModule (copy)
	if p1.current then
		pcall(task.cancel, p1.current)
		p1.current = nil
	end
	local v1 = if FFlagDictationMaxRecordingSecondsModule and p3 ~= nil then p3 else 10
	p1.current = task.spawn(function()
		-- upvalues: v1 (copy), p2 (copy)
		for i = 1, v1 do
			task.wait(1)
			p2(v1 - i)
		end
	end)
end

return {
	DEFAULT_MAX_RECORDING_SECONDS = 10,
	useDictation = function(Current)
		-- upvalues: ReactModule (copy), CreateSignalFunction (copy), DictationStateModule (copy), GetMicStoreModule (copy), UseDictationAudioPipelineModule (copy), ReactOtterModule (copy), UseSignalBindingFunction (copy), config (copy), FFlagDictationTranscriptionFinished (copy), FFlagDictationMaxRecordingSecondsModule (copy), FFlagDictationSharedMicModule (copy), DictationTriggerTypesModule (copy), FFlagDictationExplicitFinishModule (copy), Delay (copy), DictationErrorReasonModule (copy), DictationModeModule (copy), FFlagDictationSendUsageTypeModule (copy), config1 (copy), RequestMicPermissionFunction (copy), PermissionStatus (copy), formatTime (copy)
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
		local UseResult = ReactModule.useCallback(function(p4): boolean
			-- upvalues: MicStoreModule (copy), UseMemoResult1 (copy)
			local HolderId = MicStoreModule.getHolderId(p4)
			
			return HolderId ~= nil and HolderId ~= UseMemoResult1
		end, { MicStoreModule, UseMemoResult1 })
		local UseDictationAudioPipelineModuleResult = UseDictationAudioPipelineModule()
		local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
		local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
		local UseSignalBindingResult = UseSignalBindingFunction(function(p4): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p4) == DictationStateModule.Recording
		end)
		local UseSignalBindingResult1 = UseSignalBindingFunction(function(p4): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p4) == DictationStateModule.Transcribing
		end)
		local UseSignalBindingResult2 = UseSignalBindingFunction(function(p4): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			local GetResult = GetFunction(p4)
			
			return GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Transcribing
		end)
		local UseSignalBindingResult3 = UseSignalBindingFunction(function(p4): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p4) == DictationStateModule.Idle
		end)
		local UseSignalBindingResult4 = UseSignalBindingFunction(function(p4): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p4) ~= DictationStateModule.Recording
		end)
		local UseSignalBindingResult5 = UseSignalBindingFunction(function(p4): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			return GetFunction(p4) == DictationStateModule.Listening
		end)
		local UseSignalBindingResult6 = UseSignalBindingFunction(function(p4): boolean
			-- upvalues: GetFunction (copy), DictationStateModule (upval)
			local GetResult = GetFunction(p4)
			
			return GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Listening
		end)
		local UseRefResult = ReactModule.useRef(Current)
		UseRefResult.current = Current
		
		local function _()
			-- upvalues: UseRefResult (copy), config (upval)
			local Current = UseRefResult.current
			
			return if Current == nil then config else Current.logger or config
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
		
		local _ = function(p4)
			-- upvalues: UseDictationAudioPipelineModuleResult (copy), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval)
			UseDictationAudioPipelineModuleResult.stop(p4)
			
			if UseRefResult7.current then
				pcall(task.cancel, UseRefResult7.current)
				UseRefResult7.current = nil
			end
			if UseRefResult6.current then
				pcall(task.cancel, UseRefResult6.current)
				UseRefResult6.current = nil
			end
			UseAnimatedBindingResult2(ReactOtterModule.instant(0))
		end
		
		local function handleError(TranscriptionFailed, p4, Current)
			-- upvalues: UseRefResult (copy), config (upval), UseRefResult9 (copy), UseDictationAudioPipelineModuleResult (copy), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationStateModule (upval), FFlagDictationTranscriptionFinished (upval)
			local Current1 = UseRefResult.current;
			(if Current1 == nil then config else Current1.logger or config):warning("Dictation: {} ({})", p4, TranscriptionFailed)
			local Mode = if UseRefResult9.current then UseRefResult9.current.mode else nil
			UseDictationAudioPipelineModuleResult.stop(nil)
			
			if UseRefResult7.current then
				pcall(task.cancel, UseRefResult7.current)
				UseRefResult7.current = nil
			end
			if UseRefResult6.current then
				pcall(task.cancel, UseRefResult6.current)
				UseRefResult6.current = nil
			end
			UseAnimatedBindingResult2(ReactOtterModule.instant(0))
			transitionTo(DictationStateModule.Idle)
			local Current2 = UseRefResult.current
			
			if Current2 ~= nil and Current2.onError ~= nil then
				if FFlagDictationTranscriptionFinished and Current ~= nil then
					Current2.onError(Mode, TranscriptionFailed, Current)
				else
					Current2.onError(Mode, TranscriptionFailed)
				end
			end
			UseRefResult9.current = nil
		end
		
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult8 (copy), UseRefResult7 (copy), UseRefResult6 (copy), FFlagDictationSharedMicModule (upval), MicStoreModule (copy), UseMemoResult1 (copy), GetFunction (copy), DictationStateModule (upval), UseRefResult (copy)
			return function()
				-- upvalues: UseRefResult8 (upval), UseRefResult7 (upval), UseRefResult6 (upval), FFlagDictationSharedMicModule (upval), MicStoreModule (upval), UseMemoResult1 (upval), GetFunction (upval), DictationStateModule (upval), UseRefResult (upval)
				UseRefResult8.current += 1
				
				if UseRefResult7.current then
					pcall(task.cancel, UseRefResult7.current)
					UseRefResult7.current = nil
				end
				if UseRefResult6.current then
					pcall(task.cancel, UseRefResult6.current)
					UseRefResult6.current = nil
				end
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
		
		local _ = function(p4, p5, p6)
			-- upvalues: UseRefResult9 (copy), UseRefResult (copy)
			local Current = UseRefResult9.current
			local Current1 = UseRefResult.current
			
			if Current1 ~= nil and Current1.onRecordingStop ~= nil and Current ~= nil and Current.startedAt ~= nil then
				Current1.onRecordingStop(Current.mode, p4, os.clock() - Current.startedAt, p5, p6)
				
				return
			end
		end
		
		local UseRefResult10 = ReactModule.useRef(nil)
		local UseResult1 = ReactModule.useCallback(function(p4)
			-- upvalues: DictationTriggerTypesModule (upval), GetFunction (copy), FFlagDictationExplicitFinishModule (upval), UseRefResult8 (copy), UseDictationAudioPipelineModuleResult (copy), DictationStateModule (upval), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), UseRefResult9 (copy), UseRefResult (copy), config (upval), UseRefResult2 (copy), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (copy), Delay (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (copy), handleError (copy), DictationErrorReasonModule (upval)
			local P24 = p4 or DictationTriggerTypesModule.UserManual
			local GetResult = GetFunction(false)
			
			if FFlagDictationExplicitFinishModule and P24 == DictationTriggerTypesModule.SafetyIntervention then
				UseRefResult8.current += 1
				UseDictationAudioPipelineModuleResult.discardPending()
				
				if GetResult == DictationStateModule.Recording or GetResult == DictationStateModule.Transcribing then return end
				UseDictationAudioPipelineModuleResult.stop(true)
				
				if UseRefResult7.current then
					pcall(task.cancel, UseRefResult7.current)
					UseRefResult7.current = nil
				end
				if UseRefResult6.current then
					pcall(task.cancel, UseRefResult6.current)
					UseRefResult6.current = nil
				end
				UseAnimatedBindingResult2(ReactOtterModule.instant(0))
				transitionTo(DictationStateModule.Idle)
				local Current = UseRefResult9.current
				local Current1 = UseRefResult.current
				
				if Current1 ~= nil and Current1.onRecordingStop ~= nil and Current ~= nil and Current.startedAt ~= nil then
					Current1.onRecordingStop(Current.mode, P24, os.clock() - Current.startedAt, nil, nil)
				end
				UseRefResult9.current = nil
				
				return
			else
				local IsPMatch: boolean = FFlagDictationExplicitFinishModule and (GetResult == DictationStateModule.Listening and P24 == DictationTriggerTypesModule.UserManual)
				
				if GetResult == DictationStateModule.Listening and not IsPMatch then
					local Current = UseRefResult.current;
					(if Current == nil then config else Current.logger or config):debug("Dictation: exited continuous mode")
					UseDictationAudioPipelineModuleResult.stop(true)
					
					if UseRefResult7.current then
						pcall(task.cancel, UseRefResult7.current)
						UseRefResult7.current = nil
					end
					if UseRefResult6.current then
						pcall(task.cancel, UseRefResult6.current)
						UseRefResult6.current = nil
					end
					UseAnimatedBindingResult2(ReactOtterModule.instant(0))
					transitionTo(DictationStateModule.Idle)
					local Current2 = UseRefResult9.current
					local Current21 = UseRefResult.current
					
					if Current21 ~= nil and Current21.onRecordingStop ~= nil and Current2 ~= nil and Current2.startedAt ~= nil then
						Current21.onRecordingStop(Current2.mode, P24, os.clock() - Current2.startedAt, nil, nil)
					end
					UseRefResult9.current = nil
					
					return
				else
					if GetResult ~= DictationStateModule.Recording and not IsPMatch then return end
					if UseRefResult7.current then
						pcall(task.cancel, UseRefResult7.current)
						UseRefResult7.current = nil
					end
					if UseRefResult6.current then
						pcall(task.cancel, UseRefResult6.current)
						UseRefResult6.current = nil
					end
					if UseRefResult2.current then
						if FFlagDictationMaxRecordingSecondsModule and UseRefResult4.current and not IsPMatch then
							local Current = UseRefResult9.current
							local MinRecordingSeconds = if UseRefResult.current == nil then nil else UseRefResult.current.minRecordingSeconds
							
							if MinRecordingSeconds ~= nil and Current ~= nil and Current.startedAt ~= nil and os.clock() - Current.startedAt < MinRecordingSeconds then
								local Current3 = UseRefResult.current;
								(if Current3 == nil then config else Current3.logger or config):debug("Dictation: recording too short, returning to idle")
								UseDictationAudioPipelineModuleResult.stop(true)
								
								if UseRefResult7.current then
									pcall(task.cancel, UseRefResult7.current)
									UseRefResult7.current = nil
								end
								if UseRefResult6.current then
									pcall(task.cancel, UseRefResult6.current)
									UseRefResult6.current = nil
								end
								UseAnimatedBindingResult2(ReactOtterModule.instant(0))
								transitionTo(DictationStateModule.Idle)
								local Current4 = UseRefResult9.current
								local Current41 = UseRefResult.current
								
								if Current41 ~= nil and Current41.onRecordingStop ~= nil and Current4 ~= nil and Current4.startedAt ~= nil then
									Current41.onRecordingStop(Current4.mode, P24, os.clock() - Current4.startedAt, nil, true)
								end
								UseRefResult9.current = nil
								
								return
							end
						end
						if UseDictationAudioPipelineModuleResult.audioDeviceInputRef.current then
							UseDictationAudioPipelineModuleResult.audioDeviceInputRef.current.Muted = true
						end
						if FFlagDictationExplicitFinishModule and not UseDictationAudioPipelineModuleResult.finishInput() then
							local Current = UseRefResult.current;
							(if Current == nil then config else Current.logger or config):warning("Dictation: explicit finish unavailable, waiting for muted input to end speech")
						end
						if IsPMatch then
							UseDictationAudioPipelineModuleResult.drain(Delay)
							transitionTo(DictationStateModule.Idle)
							local Current = UseRefResult9.current
							local Current5 = UseRefResult.current
							
							if Current5 ~= nil and (Current5.onRecordingStop ~= nil and Current ~= nil and Current.startedAt ~= nil) then
								Current5.onRecordingStop(Current.mode, P24, os.clock() - Current.startedAt, nil, nil)
							end
							UseRefResult9.current = nil
							
							return
						else
							local Current = FFlagDictationMaxRecordingSecondsModule and UseRefResult4.current
							local Current6 = if FFlagDictationTranscriptionFinished and not Current then UseRefResult3.current else nil
							
							if Current6 == nil then
								transitionTo(DictationStateModule.Transcribing)
								local Current8 = UseRefResult.current;
								(if Current8 == nil then config else Current8.logger or config):debug("Dictation: stopped recording, waiting for transcription")
								local Current9 = UseRefResult9.current
								local Current10 = UseRefResult.current
								
								if Current10 ~= nil and Current10.onRecordingStop ~= nil and Current9 ~= nil and Current9.startedAt ~= nil then
									Current10.onRecordingStop(Current9.mode, P24, os.clock() - Current9.startedAt, nil, nil)
								end
								UseRefResult7.current = task.delay(Delay, function()
									-- upvalues: handleError (upval), DictationErrorReasonModule (upval)
									handleError(DictationErrorReasonModule.TranscriptionFailed, "transcription timed out")
								end)
								
								return
							else
								local Current7 = UseRefResult9.current
								local Current71 = UseRefResult.current
								
								if Current71 ~= nil and Current71.onRecordingStop ~= nil and Current7 ~= nil and Current7.startedAt ~= nil then
									Current71.onRecordingStop(Current7.mode, P24, os.clock() - Current7.startedAt, nil, nil)
								end
								handleError(DictationErrorReasonModule.TranscriptionFailed, "transcription finished without text: " .. Current6, Current6)
								
								return
							end
						end
					else
						local Current = UseRefResult.current;
						(if Current == nil then config else Current.logger or config):debug("Dictation: no voice activity, returning to idle")
						UseDictationAudioPipelineModuleResult.stop(nil)
						
						if UseRefResult7.current then
							pcall(task.cancel, UseRefResult7.current)
							UseRefResult7.current = nil
						end
						if UseRefResult6.current then
							pcall(task.cancel, UseRefResult6.current)
							UseRefResult6.current = nil
						end
						UseAnimatedBindingResult2(ReactOtterModule.instant(0))
						transitionTo(DictationStateModule.Idle)
						local Current11 = UseRefResult9.current
						local Current3 = UseRefResult.current
						
						if Current3 ~= nil and Current3.onRecordingStop ~= nil and Current11 ~= nil and Current11.startedAt ~= nil then
							Current3.onRecordingStop(Current11.mode, P24, os.clock() - Current11.startedAt, nil, nil)
						end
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
				
				return
			end
		end, { GetFunction })
		local MapResult = UseBindingResult:map(function(p4)
			-- upvalues: formatTime (upval)
			return formatTime(p4)
		end)
		
		return {
			getDictationState = GetFunction,
			getIsMicInUseElsewhere = UseResult,
			startDictation = ReactModule.useCallback(function(Mode)
				-- upvalues: GetFunction (copy), DictationStateModule (upval), FFlagDictationSharedMicModule (upval), MicStoreModule (copy), UseMemoResult1 (copy), UseResult2 (copy), UseRefResult9 (copy), UseRefResult8 (copy), UseRefResult2 (copy), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (copy), FFlagDictationExplicitFinishModule (upval), UseRefResult (copy), UseRefResult5 (copy), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (copy), UseDictationAudioPipelineModuleResult (copy), config (upval), DictationTriggerTypesModule (upval), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationModeModule (upval), handleError (copy), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval), UseBindingResult2 (copy), config1 (upval), UseRefResult10 (copy), RequestMicPermissionFunction (upval), PermissionStatus (upval)
				if GetFunction(false) ~= DictationStateModule.Idle then return end
				if FFlagDictationSharedMicModule or MicStoreModule.hold(UseMemoResult1, UseResult2) then
					UseRefResult9.current = { mode = Mode }
					UseRefResult8.current += 1
					local Current = UseRefResult8.current
					
					local function doStartStandard()
						-- upvalues: UseRefResult2 (upval), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (upval), FFlagDictationExplicitFinishModule (upval), UseRefResult (upval), UseRefResult5 (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult9 (upval), UseRefResult3 (upval), UseDictationAudioPipelineModuleResult (upval), config (upval), GetFunction (upval), DictationStateModule (upval), DictationTriggerTypesModule (upval), UseRefResult7 (upval), UseRefResult6 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval), handleError (upval), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval), UseBindingResult2 (upval), config1 (upval), UseRefResult10 (upval)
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
							-- upvalues: UseDictationAudioPipelineModuleResult (upval), UseRefResult (upval), config (upval), GetFunction (upval), DictationStateModule (upval), DictationTriggerTypesModule (upval), UseRefResult9 (upval), UseRefResult7 (upval), UseRefResult6 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval), UseRefResult2 (upval), FFlagDictationTranscriptionFinished (upval), UseRefResult3 (upval), Current (copy), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (upval), UseRefResult5 (upval), handleError (upval), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval)
							local Current1 = UseRefResult.current
							UseDictationAudioPipelineModuleResult.start({
								onTranscription = function(p4)
									-- upvalues: UseRefResult (upval), config (upval), GetFunction (upval), DictationStateModule (upval), DictationTriggerTypesModule (upval), UseRefResult9 (upval), UseDictationAudioPipelineModuleResult (upval), UseRefResult7 (upval), UseRefResult6 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), DictationModeModule (upval)
									local Current = UseRefResult.current;
									(if Current == nil then config else Current.logger or config):debug("Dictation: received transcription: {}", p4)
									
									if GetFunction(false) == DictationStateModule.Recording then
										local AutoPause = DictationTriggerTypesModule.AutoPause
										local CountP26 = #p4
										local Current1 = UseRefResult9.current
										local Current11 = UseRefResult.current
										
										if Current11 ~= nil and Current11.onRecordingStop ~= nil and Current1 ~= nil and Current1.startedAt ~= nil then
											Current11.onRecordingStop(Current1.mode, AutoPause, os.clock() - Current1.startedAt, CountP26, nil)
										end
									end
									UseDictationAudioPipelineModuleResult.stop(nil)
									
									if UseRefResult7.current then
										pcall(task.cancel, UseRefResult7.current)
										UseRefResult7.current = nil
									end
									if UseRefResult6.current then
										pcall(task.cancel, UseRefResult6.current)
										UseRefResult6.current = nil
									end
									UseAnimatedBindingResult2(ReactOtterModule.instant(0))
									transitionTo(DictationStateModule.Idle)
									local Current2 = UseRefResult.current
									
									if Current2 ~= nil and Current2.onTranscription ~= nil then
										Current2.onTranscription(p4, DictationModeModule.Standard)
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
								onTranscriptionFinished = if FFlagDictationTranscriptionFinished then function(Current1, p4)
									-- upvalues: UseRefResult9 (upval), Current (upval), FFlagDictationMaxRecordingSecondsModule (upval), UseRefResult4 (upval), UseRefResult5 (upval), GetFunction (upval), DictationStateModule (upval), UseRefResult3 (upval), UseRefResult (upval), config (upval), UseDictationAudioPipelineModuleResult (upval), UseRefResult7 (upval), UseRefResult6 (upval), UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), transitionTo (upval), handleError (upval), DictationErrorReasonModule (upval)
									if UseRefResult9.current ~= Current or Current1 == "text" then return end
									local Current2 = FFlagDictationMaxRecordingSecondsModule and UseRefResult4.current
									
									if Current2 and Current1 ~= "empty" and UseRefResult5.current == nil then
										UseRefResult5.current = Current1
									end
									local GetResult = GetFunction(false)
									
									if GetResult == DictationStateModule.Recording then
										UseRefResult3.current = if p4 == 0 then Current1 else nil
										
										return
									end
									if GetResult == DictationStateModule.Transcribing and p4 == 0 then
										if Current1 == "empty" and Current2 and UseRefResult5.current == nil then
											local Current4 = UseRefResult.current;
											(if Current4 == nil then config else Current4.logger or config):debug("Dictation: nothing was said, returning to idle")
											UseDictationAudioPipelineModuleResult.stop(nil)
											
											if UseRefResult7.current then
												pcall(task.cancel, UseRefResult7.current)
												UseRefResult7.current = nil
											end
											if UseRefResult6.current then
												pcall(task.cancel, UseRefResult6.current)
												UseRefResult6.current = nil
											end
											UseAnimatedBindingResult2(ReactOtterModule.instant(0))
											transitionTo(DictationStateModule.Idle)
											UseRefResult9.current = nil
											local Current5 = UseRefResult.current
											
											if Current5 ~= nil and Current5.onNoSpeech ~= nil then
												Current5.onNoSpeech()
											end
											return
										else
											local Current3 = if Current2 then UseRefResult5.current else nil
											handleError(DictationErrorReasonModule.TranscriptionFailed, "transcription finished without text: " .. (Current3 or Current1), Current3 or Current1)
										end
									end
								end else nil,
								onError = function(p4)
									-- upvalues: handleError (upval), DictationErrorReasonModule (upval)
									handleError(DictationErrorReasonModule.TranscriptionFailed, p4)
								end
							}, {
								containerName = UseRefResult.current and UseRefResult.current.containerName,
								usageType = if FFlagDictationSendUsageTypeModule and Current1 ~= nil then Current1.usageType else nil,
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
						local Delay = nil
						
						if Current1 and Current1.onRecordingStart then
							Current1.onRecordingStart(DictationModeModule.Standard, DictationTriggerTypesModule.UserManual)
						end
						repeat
							if FFlagDictationMaxRecordingSecondsModule then
								if Current1 ~= nil and Current1.maxRecordingSeconds ~= nil then
									local Floored = math.floor(Current1.maxRecordingSeconds)
									
									if Floored > 0 then
										Delay = Floored
										break
									end
								end
								Delay = 10
								break
							else
								Delay = 10
								continue
							end
						until true
						UseBindingResult2(Delay)
						UseAnimatedBindingResult2(ReactOtterModule.instant(1))
						task.defer(function()
							-- upvalues: UseAnimatedBindingResult2 (upval), ReactOtterModule (upval), FFlagDictationMaxRecordingSecondsModule (upval), Delay (copy), config1 (upval)
							UseAnimatedBindingResult2((ReactOtterModule.ease(0, if FFlagDictationMaxRecordingSecondsModule then { duration = Delay, easingStyle = Enum.EasingStyle.Linear } else config1)))
						end)
						local Current2 = UseRefResult.current;
						(if Current2 == nil then config else Current2.logger or config):debug("Dictation: started recording")
						local Delay1 = if FFlagDictationMaxRecordingSecondsModule then Delay else nil
						
						if UseRefResult6.current then
							pcall(task.cancel, UseRefResult6.current)
							UseRefResult6.current = nil
						end
						local Delay2 = if FFlagDictationMaxRecordingSecondsModule and Delay1 ~= nil then Delay1 else 10
						UseRefResult6.current = task.spawn(function()
							-- upvalues: Delay2 (copy), UseBindingResult2 (copy)
							for i = 1, Delay2 do
								task.wait(1)
								UseBindingResult2(Delay2 - i)
							end
						end)
						UseRefResult7.current = task.delay(Delay, function()
							-- upvalues: UseRefResult (upval), config (upval), UseRefResult10 (upval), DictationTriggerTypesModule (upval)
							local Current = UseRefResult.current;
							(if Current == nil then config else Current.logger or config):debug("Dictation: max recording time reached, stopping")
							
							if UseRefResult10.current then
								UseRefResult10.current(DictationTriggerTypesModule.TimeUp)
							end
						end)
					end
					
					local function doStartContinuous()
						-- upvalues: UseRefResult9 (upval), FFlagDictationExplicitFinishModule (upval), UseRefResult2 (upval), UseDictationAudioPipelineModuleResult (upval), UseRefResult (upval), config (upval), DictationModeModule (upval), handleError (upval), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval), transitionTo (upval), DictationStateModule (upval), DictationTriggerTypesModule (upval)
						local Current = UseRefResult9.current
						
						if FFlagDictationExplicitFinishModule then
							UseRefResult2.current = false
						end
						local Success, Result = pcall(function()
							-- upvalues: UseDictationAudioPipelineModuleResult (upval), UseRefResult (upval), config (upval), DictationModeModule (upval), FFlagDictationExplicitFinishModule (upval), UseRefResult9 (upval), Current (copy), UseRefResult2 (upval), handleError (upval), DictationErrorReasonModule (upval), FFlagDictationSendUsageTypeModule (upval)
							local Current1 = UseRefResult.current
							UseDictationAudioPipelineModuleResult.start({
								onTranscription = function(p4)
									-- upvalues: UseRefResult (upval), config (upval), DictationModeModule (upval)
									local Current = UseRefResult.current;
									(if Current == nil then config else Current.logger or config):debug("Dictation: continuous utterance: {}", p4)
									local Current1 = UseRefResult.current
									
									if Current1 ~= nil and Current1.onTranscription ~= nil then
										Current1.onTranscription(p4, DictationModeModule.Continuous)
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
								onError = function(p4)
									-- upvalues: FFlagDictationExplicitFinishModule (upval), UseRefResult9 (upval), Current (upval), handleError (upval), DictationErrorReasonModule (upval)
									if not FFlagDictationExplicitFinishModule or UseRefResult9.current == Current then
										handleError(DictationErrorReasonModule.TranscriptionFailed, p4)
										
										return
									end
								end
							}, {
								continuous = true,
								containerName = UseRefResult.current and UseRefResult.current.containerName,
								usageType = if FFlagDictationSendUsageTypeModule and Current1 ~= nil then Current1.usageType else nil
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
						local Current2 = UseRefResult.current;
						(if Current2 == nil then config else Current2.logger or config):debug("Dictation: entered continuous mode")
					end
					
					local function _(): boolean
						-- upvalues: UseRefResult8 (upval), Current (copy)
						return UseRefResult8.current ~= Current
					end
					
					RequestMicPermissionFunction():andThen(function(Result)
						-- upvalues: UseRefResult8 (upval), Current (copy), UseRefResult (upval), Mode (copy), PermissionStatus (upval), handleError (upval), DictationErrorReasonModule (upval), DictationModeModule (upval), doStartContinuous (copy), doStartStandard (copy)
						if UseRefResult8.current ~= Current then return end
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
							
							return
						else
							doStartStandard()
						end
					end):catch(function(Err)
						-- upvalues: UseRefResult8 (upval), Current (copy), handleError (upval), DictationErrorReasonModule (upval)
						if UseRefResult8.current == Current then
							handleError(DictationErrorReasonModule.PermissionDenied, "mic permission request failed: " .. tostring(Err))
							
							return
						end
					end)
					
					return
				end
			end, {
				UseDictationAudioPipelineModuleResult,
				GetFunction,
				MicStoreModule,
				UseMemoResult1,
				UseResult2
			}),
			stopDictation = UseResult1,
			cancel = ReactModule.useCallback(function()
				-- upvalues: UseRefResult (copy), config (upval), UseRefResult8 (copy), UseDictationAudioPipelineModuleResult (copy), UseRefResult7 (copy), UseRefResult6 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), transitionTo (copy), DictationStateModule (upval), DictationTriggerTypesModule (upval), UseRefResult9 (copy)
				local Current = UseRefResult.current;
				(if Current == nil then config else Current.logger or config):debug("Dictation: cancelled")
				UseRefResult8.current += 1
				UseDictationAudioPipelineModuleResult.stop(true)
				
				if UseRefResult7.current then
					pcall(task.cancel, UseRefResult7.current)
					UseRefResult7.current = nil
				end
				if UseRefResult6.current then
					pcall(task.cancel, UseRefResult6.current)
					UseRefResult6.current = nil
				end
				UseAnimatedBindingResult2(ReactOtterModule.instant(0))
				transitionTo(DictationStateModule.Idle)
				local UserManual = DictationTriggerTypesModule.UserManual
				local Current1 = UseRefResult9.current
				local Current11 = UseRefResult.current
				
				if Current11 ~= nil and Current11.onRecordingStop ~= nil and Current1 ~= nil and Current1.startedAt ~= nil then
					Current11.onRecordingStop(Current1.mode, UserManual, os.clock() - Current1.startedAt, nil, nil)
				end
				UseRefResult9.current = nil
			end, {}),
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