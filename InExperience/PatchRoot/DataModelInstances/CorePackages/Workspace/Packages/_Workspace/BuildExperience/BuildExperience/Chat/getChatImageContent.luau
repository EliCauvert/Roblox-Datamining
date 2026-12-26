-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.chatTypes)
local FFlagBuildChatAttachPhotosModule = require(script:FindFirstAncestor("BuildExperience").Flags.FFlagBuildChatAttachPhotos)

return function(p1)
	-- upvalues: FFlagBuildChatAttachPhotosModule (copy)
	if typeof(p1.capture) == "Object" then
		return Content.fromObject(p1.capture)
	end
	if FFlagBuildChatAttachPhotosModule and p1.previewContent ~= nil then
		return p1.previewContent
	end
	if p1.uri == nil then
		if FFlagBuildChatAttachPhotosModule and p1.id ~= nil then
			return nil
		end
		error("A chat image needs a capture object or a uri")
	end
	return p1.uri
end