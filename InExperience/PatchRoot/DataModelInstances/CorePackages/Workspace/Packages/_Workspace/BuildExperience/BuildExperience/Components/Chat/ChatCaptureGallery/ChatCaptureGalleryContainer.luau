-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local ChatCaptureGalleryViewModule = require(script.Parent.ChatCaptureGalleryView)
local UseChatCaptureGalleryViewModelModule = require(script.Parent.useChatCaptureGalleryViewModel)

return function(p1)
	-- upvalues: UseChatCaptureGalleryViewModelModule (copy), ReactModule (copy), ChatCaptureGalleryViewModule (copy)
	return ReactModule.createElement(ChatCaptureGalleryViewModule, (UseChatCaptureGalleryViewModelModule(p1)))
end