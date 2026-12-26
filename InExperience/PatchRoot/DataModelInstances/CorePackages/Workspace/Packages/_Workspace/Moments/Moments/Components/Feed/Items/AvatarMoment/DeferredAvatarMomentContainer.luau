-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local MomentsCommonModule = require(Parent.MomentsCommon)
local AvatarMomentContainerModule = require(script.Parent.AvatarMomentContainer)
local _ = require(Moments.Components.Feed.FeedTypes)
local UseDeferredAvatarMomentViewModelModule = require(script.Parent.useDeferredAvatarMomentViewModel)
local FFlagMomentsDeferAvatarPostsHydration = require(Parent.SharedFlags).FFlagMomentsDeferAvatarPostsHydration

return function(p1)
	-- upvalues: FFlagMomentsDeferAvatarPostsHydration (copy), UseDeferredAvatarMomentViewModelModule (copy), ReactModule (copy), MomentsCommonModule (copy), AvatarMomentContainerModule (copy)
	local UseDeferredAvatarMomentViewModelModuleResult = if FFlagMomentsDeferAvatarPostsHydration then UseDeferredAvatarMomentViewModelModule(p1.item) else nil
	
	if UseDeferredAvatarMomentViewModelModuleResult == nil or FFlagMomentsDeferAvatarPostsHydration and UseDeferredAvatarMomentViewModelModuleResult.item == nil then
		return ReactModule.createElement(MomentsCommonModule.Media.MomentMediaView, {
			showLoadingSkeleton = true,
			suppressTapToToggle = true,
			momentId = p1.item.moment.momentId
		})
	else
		return ReactModule.createElement(AvatarMomentContainerModule, {
			index = p1.index,
			item = UseDeferredAvatarMomentViewModelModuleResult.item
		})
	end
end