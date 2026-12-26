-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local SoundService = game:GetService("SoundService")
local VoiceChatService = game:GetService("VoiceChatService")
local RunService = game:GetService("RunService")
local LocalPlayer = game:GetService("Players").LocalPlayer

local function ShouldUseDefaultVoice() --[[ Line: 7 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SoundService (copy), VoiceChatService (copy)
	return SoundService.DefaultListenerLocation == Enum.ListenerLocation.Default and VoiceChatService.UseAudioApi == Enum.AudioApiRollout.Enabled and VoiceChatService.EnableDefaultVoice
end

local function ShouldUseCamera(): boolean --[[ Line: 13 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: SoundService (copy)
	return SoundService.DefaultListenerLocation == Enum.ListenerLocation.Camera
end

local function ShouldUseCharacter(): boolean --[[ Line: 17 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: SoundService (copy)
	return SoundService.DefaultListenerLocation == Enum.ListenerLocation.Character
end

local function ShouldSpawnListener()
	-- upvalues: SoundService (copy), VoiceChatService (copy), ShouldUseCamera (copy), ShouldUseCharacter (copy), ShouldUseDefaultVoice (copy)
	return SoundService.DefaultListenerLocation ~= Enum.ListenerLocation.None and (ShouldUseCamera() or (ShouldUseCharacter() or ShouldUseDefaultVoice()))
end

local function WireUp(AudioListener, TargetInstance) --[[ Line: 28 | Recovered 2 calls inlined by the compiler ]]
	local Wire = Instance.new("Wire")
	Wire.SourceInstance = AudioListener
	Wire.TargetInstance = TargetInstance
	Wire.Parent = AudioListener
	
	return Wire
end

local function GetMainOut() --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SoundService (copy)
	local AudioDeviceOutput = SoundService:FindFirstChildWhichIsA("AudioDeviceOutput", true)
	
	if not AudioDeviceOutput then
		local AudioDeviceOutput1 = Instance.new("AudioDeviceOutput")
		AudioDeviceOutput1.Parent = SoundService
		AudioDeviceOutput = AudioDeviceOutput1
	end
	return AudioDeviceOutput
end

local function SpawnCharacterListener(Character)
	-- upvalues: SpawnCharacterListener (copy), SoundService (copy), RunService (copy), WireUp (copy), GetMainOut (copy)
	local PrimaryPart = Character.PrimaryPart
	
	if not PrimaryPart then
		Character:GetPropertyChangedSignal("PrimaryPart"):Once(function()
			-- upvalues: SpawnCharacterListener (upval), Character (copy)
			SpawnCharacterListener(Character)
		end)
		
		return
	end
	local Attachment = Instance.new("Attachment")
	
	local function UpdateCFrame() --[[ Line: 56 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Attachment (copy)
		local CurrentCamera = workspace.CurrentCamera
		
		if CurrentCamera then
			local Rotation = CurrentCamera.CFrame.Rotation
			Attachment.WorldAxis = Rotation.XVector
			Attachment.WorldSecondaryAxis = Rotation.YVector
		end
	end
	
	
	
	UpdateCFrame()
	local AudioListener = Instance.new("AudioListener")
	AudioListener.Parent = Attachment
	Attachment.Parent = PrimaryPart
	local _ = WireUp(AudioListener, GetMainOut())
	local HeartbeatConnection = RunService.Heartbeat:Connect(UpdateCFrame)
	local Connection = nil
	Connection = Attachment.AncestryChanged:Connect(function()
		-- upvalues: Attachment (copy), HeartbeatConnection (copy), Connection (ref)
		if not Attachment:IsDescendantOf(game) then
			HeartbeatConnection:Disconnect()
			Connection:Disconnect()
		end
	end)
end

local Flag = false

local function Initialize()
	-- upvalues: SoundService (copy), VoiceChatService (copy), Flag (ref), LocalPlayer (copy), SpawnCharacterListener (copy), WireUp (copy), ShouldUseCharacter (copy), ShouldUseCamera (copy)
	if SoundService.DefaultListenerLocation == Enum.ListenerLocation.None or SoundService.DefaultListenerLocation ~= Enum.ListenerLocation.Camera and (SoundService.DefaultListenerLocation ~= Enum.ListenerLocation.Character and (SoundService.DefaultListenerLocation ~= Enum.ListenerLocation.Default or (VoiceChatService.UseAudioApi ~= Enum.AudioApiRollout.Enabled or not VoiceChatService.EnableDefaultVoice))) then return end
	if Flag then return end
	if ShouldUseCharacter() then
		local Character = LocalPlayer.Character
		
		if Character then
			SpawnCharacterListener(Character)
		end
		LocalPlayer.CharacterAdded:Connect(SpawnCharacterListener)
	elseif ShouldUseCamera() then
		local AudioDeviceOutput = SoundService:FindFirstChildWhichIsA("AudioDeviceOutput", true)
		
		if not AudioDeviceOutput then
			local AudioDeviceOutput1 = Instance.new("AudioDeviceOutput")
			AudioDeviceOutput1.Parent = SoundService
			AudioDeviceOutput = AudioDeviceOutput1
		end
		local AudioListener = Instance.new("AudioListener")
		AudioListener.Parent = workspace.CurrentCamera
		local _ = WireUp(AudioListener, AudioDeviceOutput)
	elseif SoundService.DefaultListenerLocation == Enum.ListenerLocation.Default and (VoiceChatService.UseAudioApi == Enum.AudioApiRollout.Enabled and VoiceChatService.EnableDefaultVoice) then
		local AudioListener = Instance.new("AudioListener")
		AudioListener.Parent = workspace.CurrentCamera
		local Wire = Instance.new("Wire")
		Wire.Parent = AudioListener
		local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
		AudioDeviceOutput.Parent = Wire
		Wire.SourceInstance = AudioListener
		Wire.TargetInstance = AudioDeviceOutput
	end
	Flag = true
end

Initialize()
SoundService:GetPropertyChangedSignal("DefaultListenerLocation"):Connect(Initialize)
VoiceChatService:GetPropertyChangedSignal("UseAudioApi"):Connect(Initialize)
VoiceChatService:GetPropertyChangedSignal("EnableDefaultVoice"):Connect(Initialize)

return {}