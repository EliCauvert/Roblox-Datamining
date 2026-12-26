-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local _ = require(script.Parent.BuildChatCarouselTypes)
local BuildChatCarouselViewModule = require(script.Parent.BuildChatCarouselView)
local UseBuildChatCarouselViewModelModule = require(script.Parent.useBuildChatCarouselViewModel)

return function(p1)
	-- upvalues: UseBuildChatCarouselViewModelModule (copy), ReactModule (copy), BuildChatCarouselViewModule (copy)
	return ReactModule.createElement(BuildChatCarouselViewModule, (UseBuildChatCarouselViewModelModule(p1)))
end