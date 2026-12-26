-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local EnableChatNewMessage = game:DefineFastFlag("EnableChatNewMessage", false)
local GetFFlagEnableAppChatInExperienceModule = require(script.Parent.GetFFlagEnableAppChatInExperience)

return function()
	-- upvalues: EnableChatNewMessage (copy), GetFFlagEnableAppChatInExperienceModule (copy)
	return EnableChatNewMessage and GetFFlagEnableAppChatInExperienceModule()
end