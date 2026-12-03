local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local RatingBadgeViewModule = require(script.Parent.RatingBadgeView)
local _ = require(script.Parent.RatingDisplayTypes)
local UseRatingBadgeViewModelModule = require(script.Parent.useRatingBadgeViewModel)

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: SignalsReactModule (copy), UseRatingBadgeViewModelModule (copy), ReactModule (copy), RatingBadgeViewModule (copy)
	local Controller = Frame.ratingDisplay.controller
	local UseSignalStateResult = SignalsReactModule.useSignalState(Controller.getPhase)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(Frame.ratingDisplay.getCompact)
	local UseRatingBadgeViewModelModuleResult = UseRatingBadgeViewModelModule(Controller)
	local Content = UseRatingBadgeViewModelModuleResult.content
	
	return if Content and UseSignalStateResult ~= "Resolving" and UseSignalStateResult ~= "Suppressed" and UseSignalStateResult ~= "Aborted" then ReactModule.createElement(RatingBadgeViewModule, {
		variant = Frame.variant,
		compact = UseSignalStateResult1,
		content = Content,
		onPresented = UseRatingBadgeViewModelModuleResult.onPresented,
		rootRef = Frame.rootRef,
		LayoutOrder = Frame.LayoutOrder,
		AnchorPoint = Frame.AnchorPoint,
		Position = Frame.Position
	}) else nil
end)