local FIntBuildChatMaxResourceAttachmentsModule = require(script:FindFirstAncestor("BuildExperience").Flags.FIntBuildChatMaxResourceAttachments)
local _ = require(script.Parent.chatTypes)

return function(p1, p2): number
	-- upvalues: FIntBuildChatMaxResourceAttachmentsModule (copy)
	return (math.max(0, FIntBuildChatMaxResourceAttachmentsModule - #p1 - p2))
end