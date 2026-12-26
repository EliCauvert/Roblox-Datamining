-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("ExpChatIntegration").Parent.React)
local ChatPlatformContextModule = require(script.Parent.ChatPlatformContext)

return function()
	-- upvalues: ReactModule (copy), ChatPlatformContextModule (copy)
	return ReactModule.useContext(ChatPlatformContextModule)
end