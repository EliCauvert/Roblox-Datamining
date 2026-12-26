-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local SafelyAccessPropertyModule = require(script:FindFirstAncestor("SceneUnderstanding").safelyAccessProperty)

return function(Sound)
	-- upvalues: SafelyAccessPropertyModule (copy), UserGameSettings (copy)
	if Sound.IsPlaying then
		local MasterVolume = SafelyAccessPropertyModule(UserGameSettings, "MasterVolume", 0)
		local RollOffGain = SafelyAccessPropertyModule(Sound, "RollOffGain", 0)
		
		return MasterVolume * (if Sound.SoundGroup then Sound.SoundGroup.Volume else 1) * Sound.Volume * RollOffGain
	else
		return 0
	end
end