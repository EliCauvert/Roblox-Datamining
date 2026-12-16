local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Foundation)
local SignalsReactModule = require(Parent.SignalsReact)
local RatingBadgeViewModule = require(script.Parent.RatingBadgeView)
local _ = require(script.Parent.RatingDisplayTypes)
local UseRatingBadgeViewModelModule = require(script.Parent.useRatingBadgeViewModel)

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: SignalsReactModule (copy), UseRatingBadgeViewModelModule (copy), ReactModule (copy), RatingBadgeViewModule (copy)
	local RatingDisplay = Frame.ratingDisplay
	local Controller = RatingDisplay.controller
	local UseSignalStateResult = SignalsReactModule.useSignalState(Controller.getPhase)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(RatingDisplay.getCompact)
	local UseRatingBadgeViewModelModuleResult = UseRatingBadgeViewModelModule(Controller)
	local RegisterSlotFunction = RatingDisplay.registerSlot
	local BackdropOverlay = Frame.backdropOverlay
	local RootRefFunction = Frame.rootRef
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: RegisterSlotFunction (copy), BackdropOverlay (copy), RootRefFunction (copy)
		RegisterSlotFunction(if Current then { instance = Current, backdropOverlay = BackdropOverlay } else nil)
		
		if type(RootRefFunction) == "function" then
			RootRefFunction(Current)
			
			return
		end
		if RootRefFunction then
			RootRefFunction.current = Current
		end
	end, { RegisterSlotFunction, BackdropOverlay, RootRefFunction })
	local Content = UseRatingBadgeViewModelModuleResult.content
	
	return if Content and UseSignalStateResult ~= "Resolving" and UseSignalStateResult ~= "Suppressed" and UseSignalStateResult ~= "Aborted" then ReactModule.createElement(RatingBadgeViewModule, {
		hidden = true,
		backdropOverlay = BackdropOverlay,
		compact = UseSignalStateResult1,
		content = Content,
		rootRef = UseResult,
		LayoutOrder = Frame.LayoutOrder,
		AnchorPoint = Frame.AnchorPoint,
		Position = Frame.Position
	}) else nil
end)