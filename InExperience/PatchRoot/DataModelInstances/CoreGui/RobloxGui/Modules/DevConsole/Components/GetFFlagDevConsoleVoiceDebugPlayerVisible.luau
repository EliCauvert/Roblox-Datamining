-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetFFlagVoiceDebugConsoleV2Module = require(script.Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
game:DefineFastFlag("DevConsoleVoiceDebugPlayerVisible", false)

return function()
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy)
	return game:GetFastFlag("DevConsoleVoiceDebugPlayerVisible") and GetFFlagVoiceDebugConsoleV2Module()
end