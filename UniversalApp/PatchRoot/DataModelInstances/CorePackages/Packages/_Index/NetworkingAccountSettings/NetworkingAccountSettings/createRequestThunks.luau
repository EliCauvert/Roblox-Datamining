-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local CreateGetEmailSettingsModule = require(Parent.networkRequests.createGetEmailSettings)
local _ = require(Parent.Types.networkRequestsTypes)

return function(p1)
	-- upvalues: CreateGetEmailSettingsModule (copy)
	return { GetEmailSettings = CreateGetEmailSettingsModule(p1) }
end