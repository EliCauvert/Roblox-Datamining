local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(Moments.Components.Feed.FeedTypes)
local MomentSearchViewModule = require(script.Parent.MomentSearchView)
local UseMomentSearchViewModelModule = require(script.Parent.useMomentSearchViewModel)
local UseMomentsSessionFunction = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local FFlagMomentsSurfaceEngagementTelemetry = SharedFlagsModule.FFlagMomentsSurfaceEngagementTelemetry

return function(p1)
	-- upvalues: FFlagMomentsSurfaceEngagementTelemetry (copy), UseMomentsSessionFunction (copy), ReactModule (copy), Moments (copy), UseMomentSearchViewModelModule (copy), FoundationModule (copy), MomentSearchViewModule (copy)
	local UseMomentSearchViewModelModuleResult = nil
	if FFlagMomentsSurfaceEngagementTelemetry then
		local GetMomentsSessionId = UseMomentsSessionFunction().getMomentsSessionId
		UseMomentSearchViewModelModuleResult = UseMomentSearchViewModelModule(p1, (ReactModule.useMemo(function()
			-- upvalues: Moments (upval), GetMomentsSessionId (copy)
			return require(Moments.Components.Feed.createRecommendationTelemetry)({
				feedType = "search",
				getMomentsSessionId = GetMomentsSessionId
			})
		end, { GetMomentsSessionId })))
	else
		UseMomentSearchViewModelModuleResult = UseMomentSearchViewModelModule(p1)
	end
	local UsePreferencesResult = FoundationModule.Hooks.usePreferences()
	
	return ReactModule.createElement(FoundationModule.View, { tag = "size-full" }, {
		Theme = ReactModule.createElement(FoundationModule.FoundationProvider, {
			colorMode = FoundationModule.Enums.ColorMode.Dark,
			preferences = {
				preferredTextSize = UsePreferencesResult.preferredTextSize,
				preferredTransparency = UsePreferencesResult.preferredTransparency,
				reducedMotion = UsePreferencesResult.reducedMotion,
				scale = FoundationModule.Hooks.useTokens().Config.UI.Scale
			}
		}, {
			Search = ReactModule.createElement(MomentSearchViewModule, UseMomentSearchViewModelModuleResult)
		})
	})
end