-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SduiCapabilities = require(script:FindFirstAncestor("ServerTriggeredModals").Parent.SduiSharedUtilities).SduiCapabilities

return function()
	-- upvalues: SduiCapabilities (copy)
	return SduiCapabilities.isEnabled("CAPABILITY_SUPPORTS_PIN_SHORTCUT_ACTION")
end