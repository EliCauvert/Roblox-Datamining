-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationCloudAssetsModule = require(Parent.FoundationCloudAssets)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local FeedMessageViewModule = require(Moments.Components.Feed.FeedMessageView)
local UseIsPersonalizedFeedModule = require(Moments.Hooks.useIsPersonalizedFeed)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local EmptyConfig = {
	emptyTitle = "Feature.Moments.Label.FollowingEmptyTitle",
	emptyBodyRecommended = "Feature.Moments.Description.FollowingEmptyBodyRecommended",
	emptyBodyTrending = "Feature.Moments.Description.FollowingEmptyBodyTrending",
	emptyActionRecommended = "Feature.Moments.Action.ViewRecommended",
	emptyActionTrending = "Feature.Moments.Action.ViewTrending",
	caughtUpTitle = "Feature.Moments.Label.FollowingCaughtUpTitle",
	caughtUpBody = "Feature.Moments.Description.FollowingCaughtUpBody",
	caughtUpAction = "Feature.Moments.Action.ViewOtherFeed"
}
local EmptyConfig1 = {
	emptyTitle = "Follow creators to view their Moments",
	emptyBodyRecommended = "Enjoy Moments from your favorites after you follow a few creators. View recommended to find some.",
	emptyBodyTrending = "Enjoy Moments from your favorites after you follow a few creators. View trending to find some.",
	emptyActionRecommended = "View recommended",
	emptyActionTrending = "View trending",
	caughtUpTitle = "You're caught up for now",
	caughtUpBody = "You've watched all the new Moments in this feed. Switch feeds to view more.",
	caughtUpAction = "View other feed"
}
FoundationCloudAssetsModule.preloadAsset("pictograms/magnifyglassperson")

return function(Frame)
	-- upvalues: UseLocalizationFunction (copy), EmptyConfig (copy), UseIsPersonalizedFeedModule (copy), EmptyConfig1 (copy), ReactModule (copy), FeedMessageViewModule (copy)
	local UseLocalizationResult = UseLocalizationFunction(EmptyConfig)
	local UseIsPersonalizedFeedModuleResult = UseIsPersonalizedFeedModule()
	
	local function text(CaughtUpAction) --[[ Line: 59 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: UseLocalizationResult (copy), EmptyConfig1 (upval)
		local UseLocalizationResultEntry = UseLocalizationResult[CaughtUpAction]
		
		return if UseLocalizationResultEntry == nil or UseLocalizationResultEntry == "" then EmptyConfig1[CaughtUpAction] else UseLocalizationResultEntry
	end
	
	local IsEmpty = Frame.variant == "empty"
	local EmptyBodyRecommended: string = if UseIsPersonalizedFeedModuleResult then "emptyBodyRecommended" else "emptyBodyTrending"
	local EmptyActionRecommended: string = if UseIsPersonalizedFeedModuleResult then "emptyActionRecommended" else "emptyActionTrending"
	local EmptyTitle: string = if IsEmpty then "emptyTitle" else "caughtUpTitle"
	local TextResult = text(EmptyTitle)
	local EmptyBodyRecommended1: string = if IsEmpty then EmptyBodyRecommended else "caughtUpBody"
	local TextResult1 = text(EmptyBodyRecommended1)
	local EmptyActionRecommended1: string = if IsEmpty then EmptyActionRecommended else "caughtUpAction"
	
	return ReactModule.createElement(FeedMessageViewModule, {
		tilted = true,
		LayoutOrder = Frame.LayoutOrder,
		iconName = if IsEmpty then nil else "icons/brands/moments_large",
		pictogram = if IsEmpty then "pictograms/magnifyglassperson" else nil,
		title = TextResult,
		description = TextResult1,
		primaryAction = {
			testId = "--moments-following-view-recommended",
			text = text(EmptyActionRecommended1),
			onActivated = Frame.onViewRecommended
		},
		testId = if IsEmpty then "--moments-following-empty" else "--moments-following-caught-up"
	})
end