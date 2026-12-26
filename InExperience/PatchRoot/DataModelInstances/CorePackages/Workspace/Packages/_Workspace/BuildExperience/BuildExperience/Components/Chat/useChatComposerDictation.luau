-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local ConstantsModule = require(Parent.DictationCore.Constants)
local _ = require(Parent.Signals)
local JoinPhraseModule = require(Parent.DictationCore.joinPhrase)
local UseDictationModule = require(Parent.DictationCore.useDictation)
local FFlagBuildExperienceComposerDictationSentenceJoinModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationSentenceJoin)
local FFlagBuildExperienceComposerDictationLongRecordingModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationLongRecording)
local EnsureDictationAudioModule = require(BuildExperience.utils.ensureDictationAudio)
local JoinDictatedPhraseModule = require(BuildExperience.utils.joinDictatedPhrase)
local _ = require(script.Parent.createComposerDictationTelemetry)
local DictationState = ConstantsModule.DictationState

return function(p1)
	-- upvalues: ReactModule (copy), FFlagBuildExperienceComposerDictationSentenceJoinModule (copy), JoinDictatedPhraseModule (copy), JoinPhraseModule (copy), FFlagBuildExperienceComposerDictationLongRecordingModule (copy), UseDictationModule (copy), DictationState (copy), EnsureDictationAudioModule (copy)
	local GetTextFunction = p1.getText
	local OnTextChangedFunction = p1.onTextChanged
	local OnTranscriptFunction = p1.onTranscript
	local OnEmptyTranscriptFunction = p1.onEmptyTranscript
	local Telemetry = p1.telemetry
	local UseResult = ReactModule.useCallback(function(Text: string)
		-- upvalues: Telemetry (copy), OnEmptyTranscriptFunction (copy), OnTranscriptFunction (copy), GetTextFunction (copy), FFlagBuildExperienceComposerDictationSentenceJoinModule (upval), JoinDictatedPhraseModule (upval), JoinPhraseModule (upval), OnTextChangedFunction (copy)
		if string.find(Text, "%S") == nil then
			if Telemetry ~= nil then
				Telemetry.logTranscription("empty", 0)
			end
			if OnEmptyTranscriptFunction ~= nil then
				OnEmptyTranscriptFunction()
			end
		else
			if OnTranscriptFunction == nil or not OnTranscriptFunction(Text) then
				local Text1: string = GetTextFunction()
				local JoinDictatedPhraseModuleResult = if FFlagBuildExperienceComposerDictationSentenceJoinModule then JoinDictatedPhraseModule(Text1, Text) else JoinPhraseModule(Text1, Text)
				OnTextChangedFunction(JoinDictatedPhraseModuleResult)
				
				if Telemetry ~= nil then
					local CountText1: number = if string.find(Text1, "%S") == nil then 0 else #Text1
					local CountText = #Text
					
					if FFlagBuildExperienceComposerDictationSentenceJoinModule then
						local Segment = string.sub(JoinDictatedPhraseModuleResult, #Text1 + 1)
						CountText = #(string.match(Segment, "^%s*(.*)$") or Segment)
						
						if CountText == 0 then
							CountText = #Text
						end
					end
					Telemetry.markDictatedText(JoinDictatedPhraseModuleResult, CountText, CountText1)
					Telemetry.logTranscription("inserted", #Text)
				end
			elseif Telemetry ~= nil then
				Telemetry.logTranscription("chip_picked", #Text)
			end
		end
	end, {
		GetTextFunction,
		OnTextChangedFunction,
		OnTranscriptFunction,
		OnEmptyTranscriptFunction,
		Telemetry
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(0)
	
	local function setIsStarting(Current)
		-- upvalues: UseRefResult2 (copy), UseRefResult (copy), UseStateResult2 (copy), UseRefResult1 (copy)
		UseRefResult2.current += 1
		UseRefResult.current = Current
		UseStateResult2(Current)
		
		if Current then
			local Current1 = UseRefResult2.current
			task.delay(60, function()
				-- upvalues: UseRefResult2 (upval), Current1 (copy), UseRefResult1 (upval)
				if UseRefResult2.current == Current1 and UseRefResult1.current ~= nil then
					UseRefResult1.current()
				end
			end)
		end
	end
	
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(false)
	local UseRefResult5 = ReactModule.useRef(Telemetry)
	UseRefResult5.current = Telemetry
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), UseRefResult3 (copy), UseRefResult5 (copy), UseRefResult4 (copy)
		return function()
			-- upvalues: UseRefResult2 (upval), UseRefResult3 (upval), UseRefResult5 (upval), UseRefResult4 (upval)
			UseRefResult2.current += 1
			local Current = UseRefResult3.current
			local Current1 = UseRefResult5.current
			
			if Current ~= nil and not UseRefResult4.current and Current1 ~= nil then
				UseRefResult4.current = true
				Current1.logRecordingStop("cancelled", os.clock() - Current)
			end
		end
	end, {})
	local UseRefResult6 = ReactModule.useRef(false)
	local UseRefResult7 = ReactModule.useRef(nil)
	local OnNoSpeechFunction = p1.onNoSpeech
	local MinRecordingSeconds = if FFlagBuildExperienceComposerDictationLongRecordingModule then p1.minRecordingSeconds or 0.8 else 0
	
	local function reportNoSpeech(Enabled) --[[ Line: 159 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Telemetry (copy), OnNoSpeechFunction (copy)
		if Telemetry ~= nil then
			Telemetry.logTranscription("no_speech", 0)
		end
		if OnNoSpeechFunction ~= nil and not Enabled then
			OnNoSpeechFunction()
		end
	end
	
	local UseDictationModuleResult = UseDictationModule({
		usageType = "build_input_stt",
		containerName = "BuildComposerDictation",
		maxRecordingSeconds = if FFlagBuildExperienceComposerDictationLongRecordingModule then 30 else nil,
		disableVoiceDetection = if FFlagBuildExperienceComposerDictationLongRecordingModule then true else nil,
		minRecordingSeconds = if FFlagBuildExperienceComposerDictationLongRecordingModule then MinRecordingSeconds else nil,
		onTranscription = UseResult,
		onActivityChanged = function()
			-- upvalues: UseRefResult2 (copy), UseRefResult (copy), UseStateResult2 (copy)
			UseRefResult2.current += 1
			UseRefResult.current = false
			UseStateResult2(false)
		end,
		onError = function(_, p2)
			-- upvalues: UseRefResult2 (copy), UseRefResult (copy), UseStateResult2 (copy), Telemetry (copy), p1 (copy)
			UseRefResult2.current += 1
			UseRefResult.current = false
			UseStateResult2(false)
			
			if Telemetry ~= nil then
				Telemetry.logError(p2)
			end
			if p1.onError ~= nil then
				p1.onError(p2)
			end
		end,
		onPermissionResolved = function(p2)
			-- upvalues: UseRefResult2 (copy), UseRefResult (copy), UseStateResult2 (copy), Telemetry (copy), p1 (copy)
			UseRefResult2.current += 1
			UseRefResult.current = false
			UseStateResult2(false)
			
			if Telemetry ~= nil then
				Telemetry.logPermission(p2)
			end
			if p1.onPermissionResolved ~= nil then
				p1.onPermissionResolved(p2)
			end
		end,
		onRecordingStart = function()
			-- upvalues: UseRefResult4 (copy), UseRefResult3 (copy), Telemetry (copy), p1 (copy)
			UseRefResult4.current = false
			UseRefResult3.current = os.clock()
			
			if Telemetry ~= nil then
				Telemetry.logRecordingStart()
			end
			if p1.onRecordingStart ~= nil then
				p1.onRecordingStart()
			end
		end,
		onRecordingStop = function(_, p2, p3, _, Enabled)
			-- upvalues: UseRefResult2 (copy), UseRefResult (copy), UseStateResult2 (copy), UseRefResult3 (copy), UseRefResult4 (copy), Telemetry (copy), UseRefResult6 (copy), UseRefResult7 (copy), DictationState (upval), OnNoSpeechFunction (copy), reportNoSpeech (copy)
			UseRefResult2.current += 1
			UseRefResult.current = false
			UseStateResult2(false)
			UseRefResult3.current = nil
			
			if UseRefResult4.current then return end
			UseRefResult4.current = true
			
			if Telemetry ~= nil then
				Telemetry.logRecordingStop(if UseRefResult6.current then "cancelled" else p2, p3)
			end
			local CurrentFunction = UseRefResult7.current
			
			if not UseRefResult6.current and CurrentFunction ~= nil and CurrentFunction(false) == DictationState.Idle then
				local IsEnabled = Enabled == true
				reportNoSpeech(IsEnabled)
			end
		end,
		onNoSpeech = if FFlagBuildExperienceComposerDictationLongRecordingModule then function()
			-- upvalues: Telemetry (copy), OnNoSpeechFunction (copy)
			if Telemetry ~= nil then
				Telemetry.logTranscription("no_speech", 0)
			end
			if OnNoSpeechFunction ~= nil then
				OnNoSpeechFunction()
			end
		end else nil
	})
	UseRefResult7.current = UseDictationModuleResult.getDictationState
	local StartDictationFunction = UseDictationModuleResult.startDictation
	local CancelFunction = UseDictationModuleResult.cancel
	local UseRefResult8 = ReactModule.useRef(UseDictationModuleResult)
	UseRefResult8.current = UseDictationModuleResult
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult8 (copy), UseRefResult (copy), DictationState (upval), EnsureDictationAudioModule (upval), UseRefResult2 (copy), UseStateResult2 (copy), UseRefResult1 (copy), StartDictationFunction (copy), UseRefResult6 (copy), CancelFunction (copy)
		local Copy = table.clone(UseRefResult8.current)
		
		function Copy.startDictation(p2)
			-- upvalues: UseRefResult (upval), UseRefResult8 (upval), DictationState (upval), EnsureDictationAudioModule (upval), UseRefResult2 (upval), UseStateResult2 (upval), UseRefResult1 (upval), StartDictationFunction (upval)
			if UseRefResult.current then return end
			local Current = UseRefResult8.current
			
			if Current.getDictationState(false) == DictationState.Idle and not Current.getIsMicInUseElsewhere(false) then
				EnsureDictationAudioModule()
				UseRefResult2.current += 1
				UseRefResult.current = true
				UseStateResult2(true)
				local Current1 = UseRefResult2.current
				task.delay(60, function()
					-- upvalues: UseRefResult2 (upval), Current1 (copy), UseRefResult1 (upval)
					if UseRefResult2.current == Current1 and UseRefResult1.current ~= nil then
						UseRefResult1.current()
					end
				end)
			end
			StartDictationFunction(p2)
		end
		
		function Copy.cancel()
			-- upvalues: UseRefResult6 (upval), CancelFunction (upval), UseRefResult2 (upval), UseRefResult (upval), UseStateResult2 (upval)
			UseRefResult6.current = true
			CancelFunction()
			UseRefResult6.current = false
			UseRefResult2.current += 1
			UseRefResult.current = false
			UseStateResult2(false)
		end
		
		return Copy
	end, {
		UseDictationModuleResult.getDictationState,
		UseDictationModuleResult.getIsMicInUseElsewhere,
		UseDictationModuleResult.stopDictation,
		UseDictationModuleResult.bindings.countdownProgress,
		UseDictationModuleResult.audioDeviceInput, StartDictationFunction,
		CancelFunction
	})
	local GetDictationStateFunction = UseMemoResult.getDictationState
	local CancelFunction1 = UseMemoResult.cancel
	UseRefResult1.current = CancelFunction1
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult (copy), GetDictationStateFunction (copy), DictationState (upval), CancelFunction1 (copy)
		if p1.isDisabled and (UseStateResult or GetDictationStateFunction(false) ~= DictationState.Idle) then
			CancelFunction1()
		end
	end, {
		p1.isDisabled,
		UseStateResult,
		GetDictationStateFunction,
		CancelFunction1
	})
	
	return UseMemoResult, UseStateResult
end