-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.chatTypes)
local ChatConstantsModule = require(script.Parent.chatConstants)

return function(p1): number
	-- upvalues: ChatConstantsModule (copy)
	return (math.max(0, ChatConstantsModule.MAX_IMAGE_ATTACHMENTS - #p1))
end