-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UserInputService = game:GetService("UserInputService")
local FFlagExpChatPresetChatVREnabledModule = require(script.Parent.FFlagExpChatPresetChatVREnabled)

local function isSupportedPlatform()
	-- upvalues: UserInputService (copy), FFlagExpChatPresetChatVREnabledModule (copy)
	return not UserInputService.VREnabled or FFlagExpChatPresetChatVREnabledModule
end

local ExpChatPresetChatLoadTestEnabled = game:DefineFastFlag("ExpChatPresetChatLoadTestEnabled", false)

if ExpChatPresetChatLoadTestEnabled then
	ExpChatPresetChatLoadTestEnabled = game:GetEngineFeature("TextChatPresetsEnabled")
	
	if ExpChatPresetChatLoadTestEnabled then
		if UserInputService.VREnabled then
			return FFlagExpChatPresetChatVREnabledModule
		end
		ExpChatPresetChatLoadTestEnabled = true
	end
end
return ExpChatPresetChatLoadTestEnabled