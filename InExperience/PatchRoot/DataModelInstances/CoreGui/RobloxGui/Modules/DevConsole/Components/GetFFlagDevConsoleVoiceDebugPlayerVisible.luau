local GetFFlagVoiceDebugConsoleV2Module = require(script.Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
game:DefineFastFlag("DevConsoleVoiceDebugPlayerVisible", false)

return function()
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy)
	return game:GetFastFlag("DevConsoleVoiceDebugPlayerVisible") and GetFFlagVoiceDebugConsoleV2Module()
end