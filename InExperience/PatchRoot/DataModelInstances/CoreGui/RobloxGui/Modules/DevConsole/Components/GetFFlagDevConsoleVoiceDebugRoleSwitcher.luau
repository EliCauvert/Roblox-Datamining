local GetFFlagVoiceDebugConsoleV2Module = require(script.Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
game:DefineFastFlag("DevConsoleVoiceDebugRoleSwitcher", false)

return function()
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy)
	return game:GetFastFlag("DevConsoleVoiceDebugRoleSwitcher") and GetFFlagVoiceDebugConsoleV2Module()
end