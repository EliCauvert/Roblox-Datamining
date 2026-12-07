local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local SuggestedContentRatingCardViewModule = require(script.Parent.SuggestedContentRatingCardView)
local UseSuggestedContentRatingCardViewModelModule = require(script.Parent.useSuggestedContentRatingCardViewModel)

return function(p1)
	-- upvalues: UseSuggestedContentRatingCardViewModelModule (copy), ReactModule (copy), SuggestedContentRatingCardViewModule (copy)
	local UseSuggestedContentRatingCardViewModelModuleResult = UseSuggestedContentRatingCardViewModelModule(p1.universeId)
	
	return if UseSuggestedContentRatingCardViewModelModuleResult.displayName == nil then nil else ReactModule.createElement(SuggestedContentRatingCardViewModule, {
		displayName = UseSuggestedContentRatingCardViewModelModuleResult.displayName,
		isAccepting = UseSuggestedContentRatingCardViewModelModuleResult.isAccepting,
		onAccept = UseSuggestedContentRatingCardViewModelModuleResult.onAccept,
		layoutOrder = p1.layoutOrder
	})
end