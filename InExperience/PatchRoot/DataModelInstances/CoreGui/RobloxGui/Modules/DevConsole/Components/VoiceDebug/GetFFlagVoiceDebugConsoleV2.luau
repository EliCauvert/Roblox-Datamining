local VoiceDebugConsoleV2TestOverrideModule = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local ConstantsModule = require(script.Parent.Parent.Parent.Constants)

return function()
	-- upvalues: VoiceDebugConsoleV2TestOverrideModule (copy), ConstantsModule (copy)
	local GetResult = VoiceDebugConsoleV2TestOverrideModule.get()
	
	return if GetResult == nil then game:GetEngineFeature(ConstantsModule.EngineFeature.VoiceChatDevConsoleTab2) else GetResult
end