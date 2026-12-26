-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FIntBuildChatMaxResourceAttachmentsModule = require(script:FindFirstAncestor("BuildExperience").Flags.FIntBuildChatMaxResourceAttachments)
local _ = require(script.Parent.chatTypes)

return function(p1): number
	-- upvalues: FIntBuildChatMaxResourceAttachmentsModule (copy)
	return (math.max(0, FIntBuildChatMaxResourceAttachmentsModule - #p1))
end