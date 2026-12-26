-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.8ms ]]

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

local function connectTranscriptionFinished(AudioSpeechToText, Callback) --[[ Line: 75 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: EngineFeatureAudioSpeechToTextTranscriptionFinishedModule (copy)
	if EngineFeatureAudioSpeechToTextTranscriptionFinishedModule then
		local Success, Result = pcall(function()
			-- upvalues: AudioSpeechToText (copy), Callback (copy)
			return AudioSpeechToText.TranscriptionFinished:Connect(function(p1, _, p2)
				-- upvalues: Callback (upval)
				Callback(p1, p2)
			end)
		end)
		
		return if Success then Result else nil
	else
		return nil
	end
end

local function destroyIfExists(AudioDeviceInput) --[[ Line: 93 | Recovered 4 calls inlined by the compiler ]]
	if AudioDeviceInput.current then
		AudioDeviceInput.current:Destroy()
		AudioDeviceInput.current = nil
	end
end

local function disconnectIfExists(StatusConnection) --[[ Line: 100 | Recovered 5 calls inlined by the compiler ]]
	if StatusConnection.current then
		StatusConnection.current:Disconnect()
		StatusConnection.current = nil
	end
end

local function teardownInstances(UseMemoResult)
	-- upvalues: FFlagDictationTranscriptionFinished (copy), destroyIfExists (copy), disconnectIfExists (copy)
	local TextConnection = UseMemoResult.textConnection
	disconnectIfExists(TextConnection)
	local VadConnection = UseMemoResult.vadConnection
	disconnectIfExists(VadConnection)
	if FFlagDictationTranscriptionFinished then
		local StatusConnection = UseMemoResult.statusConnection
		disconnectIfExists(StatusConnection)
	end
	local Wire = UseMemoResult.wire
	destroyIfExists(Wire)
	local AudioSTT = UseMemoResult.audioSTT
	destroyIfExists(AudioSTT)
	local AudioDeviceInput = UseMemoResult.audioDeviceInput
	destroyIfExists(AudioDeviceInput)
	local Container = UseMemoResult.container
	destroyIfExists(Container)
end

local function teardownPending(Current)
	-- upvalues: teardownInstances (copy)
	for i, Value in Current do
		pcall(task.cancel, Value)
		teardownInstances(i)
		Current[i] = nil
	end
end

return function()
	-- upvalues: ReactModule (copy), FFlagDictationTranscriptionFinished (copy), teardownInstances (copy), teardownPending (copy), EngineFeatureAudioSpeechToTextTranscriptionFinishedModule (copy), Players (copy), CoreGui (copy), FFlagDictationAudioDeviceInputEnabled (copy), FFlagDictationStreamingAudioModule (copy), FFlagDictationSendUsageTypeModule (copy), SetDictationUsageTypeModule (copy), FFlagDictationExplicitFinishModule (copy), PrepareDictationInputModule (copy), FFlagDictationMaxRecordingSecondsModule (copy), DisableDictationVoiceDetectionModule (copy), FinishDictationInputModule (copy), connectTranscriptionFinished (copy), disconnectIfExists (copy)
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
		-- upvalues: UseMemoResult (copy), FFlagDictationTranscriptionFinished (upval), UseRefResult (copy), teardownInstances (upval), EngineFeatureAudioSpeechToTextTranscriptionFinishedModule (upval), UseStateResult2 (copy), connectTranscriptionFinished (upval), disconnectIfExists (upval)
		local Data = {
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
		local VadConnection = Data.vadConnection
		disconnectIfExists(VadConnection)
		UseRefResult.current[Data] = task.delay(Delay, function()
			-- upvalues: UseRefResult (upval), Data (copy), teardownInstances (upval)
			UseRefResult.current[Data] = nil
			teardownInstances(Data)
		end)
		
		if FFlagDictationTranscriptionFinished then
			local StatusConnection = Data.statusConnection
			disconnectIfExists(StatusConnection)
			local Current = Data.audioSTT.current
			
			if Current then
				local StatusConnection1 = Data.statusConnection
				
				local function v50(_, p1)
					-- upvalues: UseRefResult (upval), Data (copy), teardownInstances (upval)
					local CurrentEntry = UseRefResult.current[Data]
					
					if p1 == 0 and CurrentEntry then
						pcall(task.cancel, CurrentEntry)
						UseRefResult.current[Data] = nil
						teardownInstances(Data)
					end
				end
				
				
				local ConnectTranscriptionFinishedResult = connectTranscriptionFinished(Current, v50)
				StatusConnection1.current = ConnectTranscriptionFinishedResult
			end
		end
		UseStateResult2(nil)
	end, { UseMemoResult })
	local UseResult2 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: Players (upval), teardownInstances (upval), UseMemoResult (copy), CoreGui (upval), FFlagDictationAudioDeviceInputEnabled (upval), FFlagDictationStreamingAudioModule (upval), FFlagDictationSendUsageTypeModule (upval), SetDictationUsageTypeModule (upval), FFlagDictationExplicitFinishModule (upval), PrepareDictationInputModule (upval), FFlagDictationMaxRecordingSecondsModule (upval), DisableDictationVoiceDetectionModule (upval), FFlagDictationTranscriptionFinished (upval), EngineFeatureAudioSpeechToTextTranscriptionFinishedModule (upval), UseStateResult2 (copy), connectTranscriptionFinished (upval)
		local LocalPlayer = Players.LocalPlayer
		
		if not LocalPlayer then
			error("No local player")
		end
		teardownInstances(UseMemoResult)
		local IsContinuous: boolean = p2 ~= nil and p2.continuous == true
		local ExpChatDictation = if p2 == nil or p2.containerName == nil then "ExpChatDictation" else p2.containerName
		local Folder = Instance.new("Folder")
		Folder.Name = ExpChatDictation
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
			local OnTranscriptionFinished = p1.onTranscriptionFinished
			local ConnectTranscriptionFinishedResult = connectTranscriptionFinished(AudioSpeechToText, OnTranscriptionFinished)
			StatusConnection.current = ConnectTranscriptionFinishedResult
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