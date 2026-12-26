-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local SceneUnderstanding = script:FindFirstAncestor("SceneUnderstanding")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local SafelyAccessPropertyModule = require(SceneUnderstanding.safelyAccessProperty)
local GetOutputWiresModule = require(SceneUnderstanding.wiring.getOutputWires)
local _ = require(SceneUnderstanding.wiring.types)
local ToWirableInstanceModule = require(SceneUnderstanding.wiring.toWirableInstance)

local function calculateSoundPotentialAudibility(Sound) --[[ Line: 13 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SafelyAccessPropertyModule (copy)
	if not Sound.IsPlaying then
		return 0
	end
	local RollOffGain = SafelyAccessPropertyModule(Sound, "RollOffGain", 0)
	local Volume = if Sound.SoundGroup then Sound.SoundGroup.Volume else 1
	
	if RollOffGain < 1 then
		RollOffGain /= 10
	end
	return Volume * Sound.Volume * RollOffGain
end

local function getOutputsOf(AudioEmitter)
	-- upvalues: GetOutputWiresModule (copy), ToWirableInstanceModule (copy)
	if typeof(AudioEmitter) == "Instance" and AudioEmitter:IsA("AudioEmitter") then
		return (AudioEmitter:GetInteractingListeners())
	end
	local List = {}
	
	for _, Value in GetOutputWiresModule(AudioEmitter) do
		local WirableInstanceModule = ToWirableInstanceModule(Value.TargetInstance)
		
		if WirableInstanceModule then
			table.insert(List, WirableInstanceModule)
		end
	end
	return List
end

local function getAudibilityMultiplierFor(AudioEmitter): number
	local NewAudibilityFor = 0
	
	for _, InteractingListener in AudioEmitter:GetInteractingListeners() do
		NewAudibilityFor += InteractingListener:GetAudibilityFor(AudioEmitter)
	end
	return NewAudibilityFor
end

local function getAudibilityOf(Object, p1): number
	-- upvalues: getOutputsOf (copy), getAudibilityOf (copy)
	local T = if p1 then p1 else {}
	
	if T[Object] then
		return 0
	end
	T[Object] = true
	local NewAudibilityFor = 1
	
	if typeof(Object) == "Instance" then
		if Object:IsA("AudioPlayer") or Object:IsA("AudioFader") then
			NewAudibilityFor = Object.Volume
		elseif Object:IsA("AudioEmitter") then
			NewAudibilityFor = 0
			
			for _, InteractingListener in Object:GetInteractingListeners() do
				NewAudibilityFor += InteractingListener:GetAudibilityFor(Object)
			end
		elseif Object:IsA("AudioDeviceOutput") then
			return 1
		end
	end
	local Total = 0
	
	for _, Value in getOutputsOf(Object) do
		Total += NewAudibilityFor * getAudibilityOf(Value, T)
	end
	return Total
end

return function(Sound: Sound)
	-- upvalues: SafelyAccessPropertyModule (copy), UserGameSettings (copy), getAudibilityOf (copy), calculateSoundPotentialAudibility (copy)
	local MasterVolume = SafelyAccessPropertyModule(UserGameSettings, "MasterVolume", 0)
	local SoundPotentialAudibility = nil
	
	if Sound:IsA("Sound") then
		SoundPotentialAudibility = calculateSoundPotentialAudibility(Sound)
	else
		SoundPotentialAudibility = getAudibilityOf(Sound)
	end
	return MasterVolume * SoundPotentialAudibility
end