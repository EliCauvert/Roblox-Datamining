-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local RecycledFeedModule = require(Parent.AvatarExperienceUIKit.RecycledFeed)
local UseCatalogViewRecyclerViewModelModule = require(script.Parent.useCatalogViewRecyclerViewModel)

return function(p1)
	-- upvalues: UseCatalogViewRecyclerViewModelModule (copy), ReactModule (copy), RecycledFeedModule (copy)
	return ReactModule.createElement(RecycledFeedModule, (UseCatalogViewRecyclerViewModelModule(p1)))
end