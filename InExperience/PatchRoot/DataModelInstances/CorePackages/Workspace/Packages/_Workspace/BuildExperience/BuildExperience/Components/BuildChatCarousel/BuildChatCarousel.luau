local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local _ = require(script.Parent.BuildChatCarouselTypes)
local BuildChatCarouselViewModule = require(script.Parent.BuildChatCarouselView)
local UseBuildChatCarouselViewModelModule = require(script.Parent.useBuildChatCarouselViewModel)

return function(p1)
	-- upvalues: UseBuildChatCarouselViewModelModule (copy), ReactModule (copy), BuildChatCarouselViewModule (copy)
	return ReactModule.createElement(BuildChatCarouselViewModule, (UseBuildChatCarouselViewModelModule(p1)))
end