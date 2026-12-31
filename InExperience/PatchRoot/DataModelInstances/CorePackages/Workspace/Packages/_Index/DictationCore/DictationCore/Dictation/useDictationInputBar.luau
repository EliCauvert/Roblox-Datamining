local DictationCore = script:FindFirstAncestor("DictationCore")
local Parent = DictationCore.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local FFlagMessageComposerDictationNotices = require(Parent.SharedFlags).FFlagMessageComposerDictationNotices
local UseDictationModule = require(script.Parent.useDictation)
local DictationModeModule = require(script.Parent.DictationMode)
local DictationInputModeModule = require(script.Parent.DictationInputMode)
local _ = require(script.Parent.requestMicPermission)
local JoinPhraseModule = require(DictationCore.Utils.joinPhrase)
local UseTranscribedSamplesModule = require(DictationCore.UI.useTranscribedSamples)
local DictationAnalyticsModule = require(DictationCore.Analytics.DictationAnalytics)
local UseDictationTelemetryModule = require(DictationCore.Analytics.useDictationTelemetry)
local UseDictationFunction = UseDictationModule.useDictation
local DictationState = UseDictationModule.DictationState
local DictationErrorReasonModule = require(script.Parent.DictationErrorReason)
local EntryPoints = DictationAnalyticsModule.EntryPoints

return function(p1)
	-- upvalues: DictationInputModeModule (copy), FFlagMessageComposerDictationNotices (copy), UseDictationTelemetryModule (copy), UseTranscribedSamplesModule (copy), ReactModule (copy), DictationModeModule (copy), JoinPhraseModule (copy), DictationErrorReasonModule (copy), UseDictationFunction (copy), DictationState (copy), EntryPoints (copy), SignalsReactModule (copy)
	local GetTextFunction = p1.getText
	local SetTextFunction = p1.setText
	local OnSubmitFunction = p1.onSubmit
	local Analytics = p1.analytics
	local InputMode = p1.inputMode or DictationInputModeModule.Standard
	local UseDictationTelemetryModuleResult = if FFlagMessageComposerDictationNotices then UseDictationTelemetryModule(Analytics) else nil
	local UseTranscribedSamplesModuleResult = UseTranscribedSamplesModule()
	local UseRefResult = ReactModule.useRef(nil)
	local UseResult = ReactModule.useCallback(function(Current, _)
		-- upvalues: UseRefResult (copy)
		UseRefResult.current = Current
	end, {})
	local OnErrorFunction = p1.onError
	local OnPermissionResolved = if FFlagMessageComposerDictationNotices then p1.onPermissionResolved else nil
	local UseResult1 = if UseDictationTelemetryModuleResult == nil then nil else ReactModule.useCallback(function(p2, PermissionDenied, p3)
		-- upvalues: DictationErrorReasonModule (upval), UseDictationTelemetryModuleResult (copy), OnErrorFunction (copy)
		if PermissionDenied ~= DictationErrorReasonModule.PermissionDenied then
			UseDictationTelemetryModuleResult.logTranscriptionFailed(p2, p3)
		end
		if OnErrorFunction ~= nil then
			OnErrorFunction(p2, PermissionDenied, p3)
		end
	end, { UseDictationTelemetryModuleResult, OnErrorFunction })
	local UseDictationResult = UseDictationFunction({
		onTranscription = ReactModule.useCallback(function(p2, Continuous)
			-- upvalues: DictationModeModule (upval), UseRefResult (copy), UseTranscribedSamplesModuleResult (copy), GetTextFunction (copy), UseDictationTelemetryModuleResult (copy), JoinPhraseModule (upval), SetTextFunction (copy), OnSubmitFunction (copy)
			if Continuous == DictationModeModule.Continuous and UseRefResult.current ~= nil then
				UseTranscribedSamplesModuleResult.commit(UseRefResult.current)
			end
			local Text = GetTextFunction()
			
			if UseDictationTelemetryModuleResult ~= nil then
				UseDictationTelemetryModuleResult.logTranscription(p2, Continuous, Text ~= nil)
			end
			if Text == nil then return end
			local JoinPhraseModuleResult = JoinPhraseModule(Text, p2)
			SetTextFunction(JoinPhraseModuleResult)
			
			if Continuous == DictationModeModule.Continuous then
				OnSubmitFunction(JoinPhraseModuleResult)
			end
		end, {
			GetTextFunction,
			SetTextFunction,
			OnSubmitFunction,
			UseTranscribedSamplesModuleResult,
			UseDictationTelemetryModuleResult
		}),
		onSpeechStarted = ReactModule.useCallback(function(Continuous)
			-- upvalues: DictationModeModule (upval), UseRefResult (copy), UseTranscribedSamplesModuleResult (copy), UseDictationTelemetryModuleResult (copy)
			if Continuous ~= DictationModeModule.Continuous then return end
			if UseRefResult.current ~= nil then
				UseTranscribedSamplesModuleResult.begin(UseRefResult.current)
			end
			if UseDictationTelemetryModuleResult ~= nil then
				UseDictationTelemetryModuleResult.logSpeechStarted()
			end
		end, {
			UseTranscribedSamplesModuleResult,
			UseDictationTelemetryModuleResult
		}),
		onActivityChanged = ReactModule.useCallback(function(p2)
			-- upvalues: UseRefResult (copy), UseTranscribedSamplesModuleResult (copy)
			if not p2 then
				UseRefResult.current = nil
				UseTranscribedSamplesModuleResult.reset()
			end
		end, { UseTranscribedSamplesModuleResult }),
		onError = if UseDictationTelemetryModuleResult == nil or Analytics == nil then p1.onError else UseResult1,
		onPermissionResolved = if UseDictationTelemetryModuleResult == nil or Analytics == nil then OnPermissionResolved else function(p2, p3)
			-- upvalues: UseDictationTelemetryModuleResult (copy), OnPermissionResolved (copy)
			UseDictationTelemetryModuleResult.logPermissionResolved(p3, p2)
			
			if OnPermissionResolved ~= nil then
				OnPermissionResolved(p2, p3)
			end
		end,
		onRecordingStart = if UseDictationTelemetryModuleResult == nil or Analytics == nil then nil else UseDictationTelemetryModuleResult.logRecordingStart,
		onRecordingStop = if UseDictationTelemetryModuleResult == nil or Analytics == nil then nil else UseDictationTelemetryModuleResult.logRecordingStop,
		logger = p1.logger,
		containerName = p1.containerName
	})
	local StartDictationFunction = UseDictationResult.startDictation
	local GetDictationStateFunction = UseDictationResult.getDictationState
	local UseResult2 = if UseDictationTelemetryModuleResult == nil then nil else ReactModule.useCallback(function(Continuous)
		-- upvalues: GetDictationStateFunction (copy), DictationState (upval), InputMode (copy), DictationInputModeModule (upval), DictationModeModule (upval), EntryPoints (upval), UseDictationTelemetryModuleResult (copy), StartDictationFunction (copy)
		if GetDictationStateFunction(false) == DictationState.Idle then
			local IsContinuousMatch: boolean = InputMode == DictationInputModeModule.Hybrid and Continuous == DictationModeModule.Continuous
			UseDictationTelemetryModuleResult.logMicClick(Continuous, if IsContinuousMatch then EntryPoints.LongPress else EntryPoints.Tap)
		end
		StartDictationFunction(Continuous)
	end, {
		StartDictationFunction,
		GetDictationStateFunction,
		InputMode,
		UseDictationTelemetryModuleResult
	})
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseDictationResult.getDictationState)
	local IsUseSignalStateResultMatch: boolean = UseSignalStateResult == DictationState.Recording or UseSignalStateResult == DictationState.Listening
	local HasText = p1.hasText
	local IsIdle = UseDictationResult.bindings.isIdle
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ReactModule (upval), HasText (copy), IsIdle (copy)
		return ReactModule.joinBindings({ hasText = HasText, isIdle = IsIdle }):map(function(p2): boolean
			return not p2.hasText or not p2.isIdle
		end)
	end, { HasText, IsIdle })
	
	return {
		dictation = if UseResult2 == nil then UseDictationResult else ReactModule.useMemo(function()
			-- upvalues: Analytics (copy), UseDictationResult (copy), UseResult2 (copy)
			if Analytics == nil then
				return UseDictationResult
			else
				local Copy = table.clone(UseDictationResult)
				Copy.startDictation = UseResult2
				
				return Copy
			end
		end, { Analytics, UseDictationResult, UseResult2 }),
		inputMode = InputMode,
		isAudioActive = IsUseSignalStateResultMatch,
		isMicVisible = UseMemoResult,
		isSubmitVisible = ReactModule.useMemo(function()
			-- upvalues: UseMemoResult (copy)
			return UseMemoResult:map(function(p2): boolean
				return not p2
			end)
		end, { UseMemoResult }),
		onWaveformSample = UseResult,
		transcribedSamplesBinding = UseTranscribedSamplesModuleResult.binding
	}
end