-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local PartyVoiceVolumeEngineFeature = game:GetEngineFeature("PartyVoiceVolume")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local _ = require(script:FindFirstAncestor("CrossExperience").Types)
local PartyVoiceAudioFaderVolumePerc = game:DefineFastInt("PartyVoiceAudioFaderVolumePerc", 100)
local AudioPlayerUpdateAssetAPIEngineFeature = game:GetEngineFeature("AudioPlayerUpdateAssetAPI")
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Config = {
		isInitialized = false,
		sfxAudioFader = nil,
		onPartyVoiceVolumeChangedSignal = nil,
		audioPlayers = {}
	}
	setmetatable(Config, Module)
	
	return Config
end

function Module:addSound(p1, Asset)
	-- upvalues: AudioPlayerUpdateAssetAPIEngineFeature (copy)
	local AudioPlayer = Instance.new("AudioPlayer")
	AudioPlayer.Parent = workspace
	
	if AudioPlayerUpdateAssetAPIEngineFeature then
		AudioPlayer.Asset = Asset
	else
		AudioPlayer.AssetId = Asset
	end
	local Wire = Instance.new("Wire")
	Wire.Parent = workspace
	Wire.SourceInstance = AudioPlayer
	Wire.TargetInstance = self.sfxAudioFader
	self.audioPlayers[p1] = AudioPlayer
end

function Module:initialize()
	-- upvalues: PartyVoiceAudioFaderVolumePerc (copy), ReplicatedStorage (copy), PartyVoiceVolumeEngineFeature (copy), UserGameSettings (copy)
	if PartyVoiceAudioFaderVolumePerc ~= 100 then
		ReplicatedStorage:WaitForChild("AudioFader").Volume = PartyVoiceAudioFaderVolumePerc / 100
	end
	local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
	AudioDeviceOutput.Parent = workspace
	local AudioFader = Instance.new("AudioFader")
	AudioFader.Parent = workspace
	
	if PartyVoiceAudioFaderVolumePerc ~= 100 then
		AudioFader.Volume = PartyVoiceAudioFaderVolumePerc / 100
	end
	local Wire = Instance.new("Wire")
	Wire.Parent = workspace
	Wire.SourceInstance = AudioFader
	Wire.TargetInstance = AudioDeviceOutput
	self.sfxAudioFader = AudioFader
	self:addSound("join", "rbxassetid://87296803139875")
	self:addSound("leave", "rbxassetid://108128059974752")
	self.isInitialized = true
	
	if PartyVoiceVolumeEngineFeature then
		self.onPartyVoiceVolumeChangedSignal = UserGameSettings:GetPropertyChangedSignal("PartyVoiceVolume"):Connect(function()
			-- upvalues: self (copy)
			self:playSound("join")
		end)
	end
end

function Module:playSound(p1)
	if not self.isInitialized then
		self:initialize()
	end
	if self.isInitialized and self.audioPlayers[p1] then
		self.audioPlayers[p1].TimePosition = 0
		self.audioPlayers[p1]:Play()
	end
end

function Module:disconnect()
	if self.onPartyVoiceVolumeChangedSignal then
		self.onPartyVoiceVolumeChangedSignal:Disconnect()
	end
end

Module.default = Module.new()

return Module