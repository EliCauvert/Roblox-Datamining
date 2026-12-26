-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GetFFlagDevConsoleVoiceDebugPlayerVisibleModule = require(script.Parent.GetFFlagDevConsoleVoiceDebugPlayerVisible)
local GetFFlagDevConsoleVoiceDebugRoleSwitcherModule = require(script.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)

return function()
	-- upvalues: GetFFlagDevConsoleVoiceDebugPlayerVisibleModule (copy), GetFFlagDevConsoleVoiceDebugRoleSwitcherModule (copy)
	return GetFFlagDevConsoleVoiceDebugPlayerVisibleModule() or GetFFlagDevConsoleVoiceDebugRoleSwitcherModule()
end