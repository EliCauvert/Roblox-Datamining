-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local ReactModule = require(script.Parent.Parent.Parent.React)
local RoactChatAnalyticsContextModule = require(script.Parent.RoactChatAnalyticsContext)

return function()
	-- upvalues: ReactModule (copy), RoactChatAnalyticsContextModule (copy)
	return ReactModule.useContext(RoactChatAnalyticsContextModule)
end