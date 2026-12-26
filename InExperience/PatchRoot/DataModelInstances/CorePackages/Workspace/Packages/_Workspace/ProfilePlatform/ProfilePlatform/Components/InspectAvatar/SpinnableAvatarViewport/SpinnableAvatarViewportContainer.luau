-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("ProfilePlatform").Parent.React)
local SpinnableAvatarViewportViewModule = require(script.Parent.SpinnableAvatarViewportView)
local UseSpinnableAvatarViewportViewModelModule = require(script.Parent.useSpinnableAvatarViewportViewModel)

return function(p1)
	-- upvalues: UseSpinnableAvatarViewportViewModelModule (copy), ReactModule (copy), SpinnableAvatarViewportViewModule (copy)
	return ReactModule.createElement(SpinnableAvatarViewportViewModule, (UseSpinnableAvatarViewportViewModelModule(p1)))
end