local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local DictationCore = script:FindFirstAncestor("DictationCore")
local Parent = DictationCore.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagDictationAudioDeviceInputEnabled = SharedFlagsModule.FFlagDictationAudioDeviceInputEnabled
local FFlagDictationTranscriptionFinished = SharedFlagsModule.FFlagDictationTranscriptionFinished
local EngineFeatureAudioSpeechToTextTranscriptionFinishedModule = FFlagDictationTranscriptionFinished and require(DictationCore.Flags.EngineFeatureAudioSpeechToTextTranscriptionFinished)
local FFlagDictationSendUsageTypeModule = require(DictationCore.Flags.FFlagDictationSendUsageType)
local DisableDictationVoiceDetectionModule = require(script.Parent.disableDictationVoiceDetection)
local FinishDictationInputModule = require(script.Parent.finishDictationInput)
local PrepareDictationInputModule = require(script.Parent.prepareDictationInput)
local FFlagDictationExplicitFinishModule = require(DictationCore.Flags.FFlagDictationExplicitFinish)
local FFlagDictationStreamingAudioModule = require(DictationCore.Flags.FFlagDictationStreamingAudio)
local FFlagDictationMaxRecordingSecondsModule = require(DictationCore.Flags.FFlagDictationMaxRecordingSeconds)
local SetDictationUsageTypeModule = require(script.Parent.setDictationUsageType)

local function _(AudioSpeechToText, p1)
	-- upvalues: EngineFeatureAudioSpeechToTextTranscriptionFinishedModule (copy)
	if EngineFeatureAudioSpeechToTextTranscriptionFinishedModule then
		local Success, Result = pcall(function()
			-- upvalues: AudioSpeechToText (copy), p1 (copy)
			return AudioSpeechToText.TranscriptionFinished:Connect(function(p2, _, p3)
				-- upvalues: p1 (upval)
				p1(p2, p3)
			end)
		end)
		
		return if Success then Result else nil
	else
		return nil
	end
end

local _ = function(p1)
	if p1.current then
		p1.current:Destroy()
		p1.current = nil
	end
end

local _ = function(p1)
	if p1.current then
		p1.current:Disconnect()
		p1.current = nil
	end
end

local function teardownInstances(UseMemoResult)
	-- upvalues: FFlagDictationTranscriptionFinished (copy)
	local TextConnection = UseMemoResult.textConnection
	
	if TextConnection.current then
		TextConnection.current:Disconnect()
		TextConnection.current = nil
	end
	local VadConnection = UseMemoResult.vadConnection
	
	if VadConnection.current then
		VadConnection.current:Disconnect()
		VadConnection.current = nil
	end
	if FFlagDictationTranscriptionFinished then
		local StatusConnection = UseMemoResult.statusConnection
		
		if StatusConnection.current then
			StatusConnection.current:Disconnect()
			StatusConnection.current = nil
		end
	end
	local Wire = UseMemoResult.wire
	
	if Wire.current then
		Wire.current:Destroy()
		Wire.current = nil
	end
	local AudioSTT = UseMemoResult.audioSTT
	
	if AudioSTT.current then
		AudioSTT.current:Destroy()
		AudioSTT.current = nil
	end
	local AudioDeviceInput = UseMemoResult.audioDeviceInput
	
	if AudioDeviceInput.current then
		AudioDeviceInput.current:Destroy()
		AudioDeviceInput.current = nil
	end
	local Container = UseMemoResult.container
	
	if Container.current then
		Container.current:Destroy()
		Container.current = nil
	end
end

local function teardownPending(Current)
	-- upvalues: teardownInstances (copy)
	for i, value in Current do
		pcall(task.cancel, value)
		teardownInstances(i)
		Current[i] = nil
	end
end

return function()
	-- upvalues: ReactModule (copy), FFlagDictationTranscriptionFinished (copy), teardownInstances (copy), teardownPending (copy), EngineFeatureAudioSpeechToTextTranscriptionFinishedModule (copy), Players (copy), CoreGui (copy), FFlagDictationAudioDeviceInputEnabled (copy), FFlagDictationStreamingAudioModule (copy), FFlagDictationSendUsageTypeModule (copy), SetDictationUsageTypeModule (copy), FFlagDictationExplicitFinishModule (copy), PrepareDictationInputModule (copy), FFlagDictationMaxRecordingSecondsModule (copy), DisableDictationVoiceDetectionModule (copy), FinishDictationInputModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef({})
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseRefResult6 = ReactModule.useRef(nil)
	local UseRefResult7 = if FFlagDictationTranscriptionFinished then ReactModule.useRef(nil) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseRefResult4 (copy), UseRefResult5 (copy), UseRefResult6 (copy), UseRefResult7 (copy)
		return {
			audioDeviceInput = UseRefResult1,
			audioSTT = UseRefResult2,
			wire = UseRefResult3,
			container = UseRefResult4,
			textConnection = UseRefResult5,
			vadConnection = UseRefResult6,
			statusConnection = UseRefResult7
		}
	end, {})
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: teardownInstances (upval), UseMemoResult (copy), teardownPending (upval), UseRefResult (copy), UseStateResult2 (copy)
		teardownInstances(UseMemoResult)
		
		if p1 then
			teardownPending(UseRefResult.current)
		end
		UseStateResult2(nil)
	end, { UseMemoResult })
	local UseResult1 = ReactModule.useCallback(function(Delay)
		-- upvalues: UseMemoResult (copy), FFlagDictationTranscriptionFinished (upval), UseRefResult (copy), teardownInstances (upval), EngineFeatureAudioSpeechToTextTranscriptionFinishedModule (upval), UseStateResult2 (copy)
		local config = {
			audioDeviceInput = { current = UseMemoResult.audioDeviceInput.current },
			audioSTT = { current = UseMemoResult.audioSTT.current },
			wire = { current = UseMemoResult.wire.current },
			container = { current = UseMemoResult.container.current },
			textConnection = { current = UseMemoResult.textConnection.current },
			vadConnection = { current = UseMemoResult.vadConnection.current },
			statusConnection = if FFlagDictationTranscriptionFinished then { current = UseMemoResult.statusConnection.current } else UseMemoResult.statusConnection
		}
		UseMemoResult.audioDeviceInput.current = nil
		UseMemoResult.audioSTT.current = nil
		UseMemoResult.wire.current = nil
		UseMemoResult.container.current = nil
		UseMemoResult.textConnection.current = nil
		UseMemoResult.vadConnection.current = nil
		
		if FFlagDictationTranscriptionFinished then
			UseMemoResult.statusConnection.current = nil
		end
		local VadConnection = config.vadConnection
		
		if VadConnection.current then
			VadConnection.current:Disconnect()
			VadConnection.current = nil
		end
		UseRefResult.current[config] = task.delay(Delay, function()
			-- upvalues: UseRefResult (upval), config (copy), teardownInstances (upval)
			UseRefResult.current[config] = nil
			teardownInstances(config)
		end)
		
		if FFlagDictationTranscriptionFinished then
			local StatusConnection = config.statusConnection
			
			if StatusConnection.current then
				StatusConnection.current:Disconnect()
				StatusConnection.current = nil
			end
			local Current = config.audioSTT.current
			
			if Current then
				local StatusConnection1 = config.statusConnection
				
				local function v50(_, p1)
					-- upvalues: UseRefResult (upval), config (copy), teardownInstances (upval)
					local CurrentEntry = UseRefResult.current[config]
					
					if p1 == 0 and CurrentEntry then
						pcall(task.cancel, CurrentEntry)
						UseRefResult.current[config] = nil
						teardownInstances(config)
					end
				end
				local Current1 = nil
				
				if EngineFeatureAudioSpeechToTextTranscriptionFinishedModule then
					local Success, Result = pcall(function()
						-- upvalues: Current (copy), v50 (copy)
						return Current.TranscriptionFinished:Connect(function(p1, _, p2)
							-- upvalues: v50 (upval)
							v50(p1, p2)
						end)
					end)
					Current1 = if Success then Result else nil
				else
					Current1 = nil
				end
				StatusConnection1.current = Current1
			end
		end
		UseStateResult2(nil)
	end, { UseMemoResult })
	local UseResult2 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: Players (upval), teardownInstances (upval), UseMemoResult (copy), CoreGui (upval), FFlagDictationAudioDeviceInputEnabled (upval), FFlagDictationStreamingAudioModule (upval), FFlagDictationSendUsageTypeModule (upval), SetDictationUsageTypeModule (upval), FFlagDictationExplicitFinishModule (upval), PrepareDictationInputModule (upval), FFlagDictationMaxRecordingSecondsModule (upval), DisableDictationVoiceDetectionModule (upval), FFlagDictationTranscriptionFinished (upval), EngineFeatureAudioSpeechToTextTranscriptionFinishedModule (upval), UseStateResult2 (copy)
		local LocalPlayer = Players.LocalPlayer
		
		if not LocalPlayer then
			error("No local player")
		end
		teardownInstances(UseMemoResult)
		local IsContinuous: boolean = p2 ~= nil and p2.continuous == true
		local Folder = Instance.new("Folder")
		Folder.Name = if p2 == nil or p2.containerName == nil then "ExpChatDictation" else p2.containerName
		Folder.Parent = CoreGui
		UseMemoResult.container.current = Folder
		local AudioDeviceInput = Instance.new("AudioDeviceInput")
		
		if FFlagDictationAudioDeviceInputEnabled then
			pcall(function()
				-- upvalues: AudioDeviceInput (copy)
				AudioDeviceInput.DictationEnabled = true
			end)
		end
		AudioDeviceInput.Player = LocalPlayer
		AudioDeviceInput.Muted = false
		
		if FFlagDictationStreamingAudioModule and IsContinuous then
			AudioDeviceInput.Streaming = true
		end
		AudioDeviceInput.Parent = Folder
		AudioDeviceInput.Active = true
		UseMemoResult.audioDeviceInput.current = AudioDeviceInput
		local AudioSpeechToText = Instance.new("AudioSpeechToText")
		
		if FFlagDictationStreamingAudioModule and IsContinuous then
			AudioSpeechToText.Streaming = true
		end
		AudioSpeechToText.DictationEnabled = true
		
		if FFlagDictationSendUsageTypeModule then
			SetDictationUsageTypeModule(AudioSpeechToText, IsContinuous, if p2 == nil then nil else p2.usageType)
		end
		if FFlagDictationExplicitFinishModule and PrepareDictationInputModule(AudioSpeechToText) and FFlagDictationMaxRecordingSecondsModule and p2 ~= nil and p2.disableVoiceDetection == true then
			DisableDictationVoiceDetectionModule(AudioSpeechToText)
		end
		AudioSpeechToText.Enabled = true
		AudioSpeechToText.Parent = Folder
		UseMemoResult.audioSTT.current = AudioSpeechToText
		local Wire = Instance.new("Wire")
		Wire.SourceInstance = AudioDeviceInput
		Wire.TargetInstance = AudioSpeechToText
		Wire.Parent = Folder
		UseMemoResult.wire.current = Wire
		UseMemoResult.textConnection.current = AudioSpeechToText:GetPropertyChangedSignal("Text"):Connect(function()
			-- upvalues: AudioSpeechToText (copy), IsContinuous (copy), p1 (copy)
			local Text = AudioSpeechToText.Text
			
			if Text and Text ~= "" then
				if IsContinuous then
					AudioSpeechToText.Text = ""
				end
				p1.onTranscription(Text)
			end
		end)
		
		if FFlagDictationTranscriptionFinished and p1.onTranscriptionFinished then
			local StatusConnection = UseMemoResult.statusConnection
			local OnTranscriptionFinishedFunction = p1.onTranscriptionFinished
			local Current = nil
			
			if EngineFeatureAudioSpeechToTextTranscriptionFinishedModule then
				local Success, Result = pcall(function()
					-- upvalues: AudioSpeechToText (copy), OnTranscriptionFinishedFunction (copy)
					return AudioSpeechToText.TranscriptionFinished:Connect(function(p3, _, p4)
						-- upvalues: OnTranscriptionFinishedFunction (upval)
						OnTranscriptionFinishedFunction(p3, p4)
					end)
				end)
				Current = if Success then Result else nil
			else
				Current = nil
			end
			StatusConnection.current = Current
		end
		if p1.onSpeechStarted then
			local OnSpeechStartedFunction = p1.onSpeechStarted
			UseMemoResult.vadConnection.current = AudioSpeechToText:GetPropertyChangedSignal("VoiceDetected"):Connect(function()
				-- upvalues: AudioSpeechToText (copy), OnSpeechStartedFunction (copy)
				if AudioSpeechToText.VoiceDetected then
					OnSpeechStartedFunction()
				end
			end)
		end
		UseStateResult2(AudioDeviceInput)
		
		return AudioDeviceInput
	end, { UseMemoResult })
	ReactModule.useEffect(function()
		-- upvalues: teardownInstances (upval), UseMemoResult (copy), teardownPending (upval), UseRefResult (copy)
		return function()
			-- upvalues: teardownInstances (upval), UseMemoResult (upval), teardownPending (upval), UseRefResult (upval)
			teardownInstances(UseMemoResult)
			teardownPending(UseRefResult.current)
		end
	end, { UseMemoResult })
	
	return ReactModule.useMemo(function()
		-- upvalues: UseResult2 (copy), FinishDictationInputModule (upval), UseMemoResult (copy), UseResult (copy), UseResult1 (copy), teardownPending (upval), UseRefResult (copy), UseStateResult (copy), UseRefResult1 (copy)
		return {
			start = UseResult2,
			finishInput = function()
				-- upvalues: FinishDictationInputModule (upval), UseMemoResult (upval)
				return FinishDictationInputModule(UseMemoResult.audioSTT.current)
			end,
			stop = UseResult,
			drain = UseResult1,
			discardPending = function()
				-- upvalues: teardownPending (upval), UseRefResult (upval)
				teardownPending(UseRefResult.current)
			end,
			audioDeviceInput = UseStateResult,
			audioDeviceInputRef = UseRefResult1
		}
	end, {
		UseResult2,
		UseResult,
		UseResult1,
		UseStateResult,
		UseMemoResult
	})
end