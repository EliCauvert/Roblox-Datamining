-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagAppChatEnableAutotranslationModule = require(script.Parent.FFlagAppChatEnableAutotranslation)
game:DefineFastFlag("AppChatEnableManualTranslation", false)

return function()
	-- upvalues: FFlagAppChatEnableAutotranslationModule (copy)
	return game:GetFastFlag("AppChatEnableManualTranslation") and FFlagAppChatEnableAutotranslationModule
end