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
	
	return if UseDeferredAvatarMomentViewModelModuleResult == nil or FFlagMomentsDeferAvatarPostsHydration and UseDeferredAvatarMomentViewModelModuleResult.item == nil then ReactModule.createElement(MomentsCommonModule.Media.MomentMediaView, {
		showLoadingSkeleton = true,
		suppressTapToToggle = true,
		momentId = p1.item.moment.momentId
	}) else ReactModule.createElement(AvatarMomentContainerModule, {
		index = p1.index,
		item = UseDeferredAvatarMomentViewModelModuleResult.item
	})
end