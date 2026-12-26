-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local ChatAttachmentMenuViewModule = require(script.Parent.ChatAttachmentMenuView)
local UseChatAttachmentMenuViewModelModule = require(script.Parent.useChatAttachmentMenuViewModel)

return function(p1)
	-- upvalues: UseChatAttachmentMenuViewModelModule (copy), ReactModule (copy), ChatAttachmentMenuViewModule (copy)
	return ReactModule.createElement(ChatAttachmentMenuViewModule, (UseChatAttachmentMenuViewModelModule(p1)))
end