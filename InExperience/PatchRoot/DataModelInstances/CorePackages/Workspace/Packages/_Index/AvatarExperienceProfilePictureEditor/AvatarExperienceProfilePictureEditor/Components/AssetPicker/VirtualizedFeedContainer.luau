-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent.React)
local VirtualizedFeedViewModule = require(script.Parent.VirtualizedFeedView)
local UseVirtualizedFeedViewModelModule = require(script.Parent.useVirtualizedFeedViewModel)

return function(p1)
	-- upvalues: UseVirtualizedFeedViewModelModule (copy), ReactModule (copy), VirtualizedFeedViewModule (copy)
	return ReactModule.createElement(VirtualizedFeedViewModule, (UseVirtualizedFeedViewModelModule(p1)))
end