local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local ReactModule = require(Parent.React)
local RecycledFeedModule = require(Parent.AvatarExperienceUIKit.RecycledFeed)
local UseCatalogViewRecyclerViewModelModule = require(script.Parent.useCatalogViewRecyclerViewModel)

return function(p1)
	-- upvalues: UseCatalogViewRecyclerViewModelModule (copy), ReactModule (copy), RecycledFeedModule (copy)
	return ReactModule.createElement(RecycledFeedModule, (UseCatalogViewRecyclerViewModelModule(p1)))
end