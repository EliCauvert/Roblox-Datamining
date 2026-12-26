-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GetFFlagPackagifySettingsShowSignalModule = require(script.Parent.GetFFlagPackagifySettingsShowSignal)
game:DefineFastFlag("NotificationModalSetMenuIsOpen", false)

return function()
	-- upvalues: GetFFlagPackagifySettingsShowSignalModule (copy)
	return GetFFlagPackagifySettingsShowSignalModule() and game:GetFastFlag("NotificationModalSetMenuIsOpen")
end