-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactSceneUnderstanding = script:FindFirstAncestor("ReactSceneUnderstanding")
local SoundService = game:GetService("SoundService")
local CryoModule = require(ReactSceneUnderstanding.Parent.Cryo)
local ReactModule = require(ReactSceneUnderstanding.Parent.React)
local UseTimedLoopModule = require(ReactSceneUnderstanding.useTimedLoop)
local UseStateFunction = ReactModule.useState

local function getAllAudioSources()
	-- upvalues: SoundService (copy), CryoModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: SoundService (upval)
		return SoundService:GetAudioInstances()
	end)
	
	if Success then
		return CryoModule.List.filter(Result, function(Object)
			return Object:IsA("Sound") or Object:IsA("AudioPlayer")
		end)
	else
		return {}
	end
end

return function()
	-- upvalues: UseStateFunction (copy), getAllAudioSources (copy), UseTimedLoopModule (copy)
	local UseStateResult, UseStateResult2 = UseStateFunction(getAllAudioSources)
	UseTimedLoopModule(1, function()
		-- upvalues: UseStateResult2 (copy), getAllAudioSources (upval)
		UseStateResult2(getAllAudioSources())
	end)
	
	return UseStateResult
end