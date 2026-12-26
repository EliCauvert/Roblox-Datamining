-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local InExperienceLocalesModule = require(Parent.InExperienceLocales)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local RatingBadgeViewModule = require(script.Parent.RatingBadgeView)
local _ = require(script.Parent.RatingDisplayTypes)
local UseRatingBadgeViewModelModule = require(script.Parent.useRatingBadgeViewModel)
local LocalizationService = game:GetService("LocalizationService")

local function OverlayBadge(p1)
	-- upvalues: UseRatingBadgeViewModelModule (copy), SignalsReactModule (copy), ReactModule (copy), FoundationModule (copy), RatingBadgeViewModule (copy)
	local UseRatingBadgeViewModelModuleResult = UseRatingBadgeViewModelModule(p1.controller)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.getVariant)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(p1.getCompact)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState(p1.getCarried)
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(p1.getFade)
	local Card = if UseSignalStateResult2 then "Card" else UseSignalStateResult
	
	return ReactModule.createElement(FoundationModule.View, { tag = "size-full-full padding-bottom-large" }, {
		Holder = ReactModule.createElement(FoundationModule.View, {
			Visible = false,
			testId = "rating-display-overlay",
			tag = {
				["auto-xy"] = true,
				["anchor-bottom-center"] = UseSignalStateResult2,
				["anchor-center-center"] = not UseSignalStateResult2
			},
			Position = if UseSignalStateResult2 then UDim2.fromScale(0.5, 1) else nil,
			ref = p1.holderRef
		}, {
			Badge = if UseRatingBadgeViewModelModuleResult.content then ReactModule.createElement(RatingBadgeViewModule, {
				variant = Card,
				compact = UseSignalStateResult1,
				content = UseRatingBadgeViewModelModuleResult.content,
				fade = UseSignalBindingResult,
				onPresented = UseRatingBadgeViewModelModuleResult.onPresented
			}) else nil
		})
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), InExperienceLocalesModule (copy), LocalizationService (copy), FoundationModule (copy), LocalizationModule (copy), OverlayBadge (copy)
	return ReactModule.createElement(FoundationModule.FoundationProvider, { colorMode = FoundationModule.Enums.ColorMode.Dark }, {
		Localization = ReactModule.createElement(LocalizationModule.LocalizationProvider, {
			localization = ReactModule.useMemo(function()
				-- upvalues: InExperienceLocalesModule (upval), LocalizationService (upval)
				return InExperienceLocalesModule.Localization.new(LocalizationService.RobloxLocaleId)
			end, {})
		}, { Badge = ReactModule.createElement(OverlayBadge, p1) })
	})
end