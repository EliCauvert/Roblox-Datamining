local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local Button = FoundationModule.Button
local UseSignalStateFunction = SignalsReactModule.useSignalState
local _ = require(Moments.ExperienceDetailsSheet.Types)
local FeedContextModule = require(Moments.Components.Feed.FeedContext)
local UseJoinExperienceModule = require(script.Parent.useJoinExperience)
local UseJoinCtaImpressionModule = require(script.Parent.useJoinCtaImpression)
local GetMomentsPreferencesStoreModule = require(Moments.Stores.GetMomentsPreferencesStore)
local FFlagMomentsFixRecommendationImpressionLifecycle = SharedFlagsModule.FFlagMomentsFixRecommendationImpressionLifecycle
local NavigationDestinationTypeModule = require(Moments.Enums.NavigationDestinationType)
local FFlagMomentsNavigationEvent = SharedFlagsModule.FFlagMomentsNavigationEvent
local FFlagMomentsPlayEvent = SharedFlagsModule.FFlagMomentsPlayEvent

return ReactModule.memo(function(Frame)
	-- upvalues: UseJoinExperienceModule (copy), UseSignalStateFunction (copy), GetMomentsPreferencesStoreModule (copy), UseJoinCtaImpressionModule (copy), FFlagMomentsFixRecommendationImpressionLifecycle (copy), FeedContextModule (copy), ReactModule (copy), Button (copy), FoundationModule (copy), FFlagMomentsNavigationEvent (copy), NavigationDestinationTypeModule (copy), FFlagMomentsPlayEvent (copy)
	local UseJoinExperienceModuleResult = UseJoinExperienceModule()
	local UseSignalStateResult = UseSignalStateFunction(GetMomentsPreferencesStoreModule(false).getIsTeleporting)
	UseJoinCtaImpressionModule(Frame.isDisabled == true, Frame.reportsImpression == true)
	local UseFeedOptionalResult = if FFlagMomentsFixRecommendationImpressionLifecycle then FeedContextModule.useFeedOptional() else nil
	local Context = Frame.context
	
	return ReactModule.createElement(Button, {
		LayoutOrder = Frame.LayoutOrder,
		text = Frame.text,
		size = FoundationModule.Enums.InputSize.Medium,
		variant = FoundationModule.Enums.ButtonVariant.Emphasis,
		isDisabled = Frame.isDisabled == true or UseSignalStateResult,
		testId = Frame.testId,
		onActivated = function()
			-- upvalues: FFlagMomentsFixRecommendationImpressionLifecycle (upval), UseFeedOptionalResult (ref), FFlagMomentsNavigationEvent (upval), NavigationDestinationTypeModule (upval), UseJoinExperienceModuleResult (copy), Context (copy), FFlagMomentsPlayEvent (upval)
			local FlushViewResult = if FFlagMomentsFixRecommendationImpressionLifecycle and UseFeedOptionalResult ~= nil then UseFeedOptionalResult.flushView(if FFlagMomentsNavigationEvent then NavigationDestinationTypeModule.ExperienceJoin else nil) else nil
			UseJoinExperienceModuleResult(Context, nil, if FFlagMomentsPlayEvent then FlushViewResult else nil)
		end
	})
end)