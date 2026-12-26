-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GetFFlagVoiceDebugConsoleV2Module = require(script.Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
game:DefineFastFlag("DevConsoleVoiceDebugRoleSwitcher", false)

return function()
	-- upvalues: GetFFlagVoiceDebugConsoleV2Module (copy)
	return game:GetFastFlag("DevConsoleVoiceDebugRoleSwitcher") and GetFFlagVoiceDebugConsoleV2Module()
end