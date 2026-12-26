-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local ReactModule = require(Parent.React)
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
	local Variant = Frame.variant
	local RootRefFunction = Frame.rootRef
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: RegisterSlotFunction (copy), Variant (copy), RootRefFunction (copy)
		RegisterSlotFunction(if Current then { instance = Current, variant = Variant } else nil)
		
		if type(RootRefFunction) == "function" then
			RootRefFunction(Current)
			
			return
		end
		if RootRefFunction then
			RootRefFunction.current = Current
		end
	end, { RegisterSlotFunction, Variant, RootRefFunction })
	local Content = UseRatingBadgeViewModelModuleResult.content
	
	if Content and UseSignalStateResult ~= "Resolving" and UseSignalStateResult ~= "Suppressed" and UseSignalStateResult ~= "Aborted" then
		return ReactModule.createElement(RatingBadgeViewModule, {
			hidden = true,
			variant = Variant,
			compact = UseSignalStateResult1,
			content = Content,
			rootRef = UseResult,
			LayoutOrder = Frame.LayoutOrder,
			AnchorPoint = Frame.AnchorPoint,
			Position = Frame.Position
		})
	else
		return nil
	end
end)