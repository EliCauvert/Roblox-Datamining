local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local LoadingScreenTelemetryModule = require(ProgressLoading.LoadingScreenTelemetry)
local _ = require(script.Parent.RatingBadgeView)
local GetRatingBadgeContentModule = require(script.Parent.getRatingBadgeContent)
local _ = require(script.Parent.RatingDisplayTypes)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: SignalsReactModule (copy), UseLocalizationFunction (copy), ReactModule (copy), GetRatingBadgeContentModule (copy), LoadingScreenTelemetryModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.getDisplayRating)
	local Separator = UseLocalizationFunction({ separator = "Feature.GameDetails.Label.FriendsSeparator" }).separator
	
	return {
		content = ReactModule.useMemo(function()
			-- upvalues: GetRatingBadgeContentModule (upval), UseSignalStateResult (copy), Separator (copy)
			return GetRatingBadgeContentModule(UseSignalStateResult, Separator)
		end, { UseSignalStateResult, Separator }),
		onPresented = ReactModule.useCallback(function(p2)
			-- upvalues: LoadingScreenTelemetryModule (upval), p1 (copy)
			if p2 ~= "Success" then
				LoadingScreenTelemetryModule.countRatingBadgeIconNotLoaded(p2)
			end
			p1.reportPresented()
		end, { p1 })
	}
end