-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local VoiceDebugConsoleV2TestOverrideModule = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)

return function()
	-- upvalues: VoiceDebugConsoleV2TestOverrideModule (copy), ConstantsModule (copy)
	local GetResult = VoiceDebugConsoleV2TestOverrideModule.get()
	
	if GetResult == nil then
		return game:GetEngineFeature(ConstantsModule.EngineFeature.VoiceChatDevConsoleTab2)
	else
		return GetResult
	end
end