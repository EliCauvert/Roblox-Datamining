-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local VideoLiftViewModule = require(script.Parent.VideoLiftView)
local UseVideoLiftViewModelModule = require(script.Parent.useVideoLiftViewModel)

return function(p1)
	-- upvalues: UseVideoLiftViewModelModule (copy), ReactModule (copy), VideoLiftViewModule (copy)
	local UseVideoLiftViewModelModuleResult = UseVideoLiftViewModelModule(p1.feedItemId)
	
	return ReactModule.createElement(VideoLiftViewModule, {
		size = UseVideoLiftViewModelModuleResult.size,
		position = UseVideoLiftViewModelModuleResult.position,
		mediaSurface = UseVideoLiftViewModelModuleResult.mediaSurface,
		onItemRectChanged = UseVideoLiftViewModelModuleResult.onItemRectChanged
	}, p1.children)
end