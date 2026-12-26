-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local NavigationModule = require(Parent.Navigation)
local SocialStopwatchModule = require(Parent.SocialStopwatch)
local AppPage = RobloxAppEnumsModule.AppPage
local UseNavigationFunction = NavigationModule.useNavigation
local AddFriendsTileModule = require(script.Parent.AddFriendsTile)
local UseSocialCarouselAnalyticsModule = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local UseSocialCarouselContextModule = require(SocialCarousel.Contexts.useSocialCarouselContext)
local ConstantsModule = require(SocialCarousel.Common.Constants)
local UseNewFriendRequestsCountModule = require(SocialCarousel.Hooks.useNewFriendRequestsCount)

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseSocialCarouselAnalyticsModule (copy), UseSocialCarouselContextModule (copy), UseNewFriendRequestsCountModule (copy), ReactModule (copy), SocialStopwatchModule (copy), AppPage (copy), ConstantsModule (copy), AddFriendsTileModule (copy), CryoModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseSocialCarouselAnalyticsModuleResult = UseSocialCarouselAnalyticsModule()
	local UseSocialCarouselContextModuleResult = UseSocialCarouselContextModule()
	local UseNewFriendRequestsCountModuleResult = UseNewFriendRequestsCountModule()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseSocialCarouselAnalyticsModuleResult (copy), p1 (copy), SocialStopwatchModule (upval), UseNavigationResult (copy), AppPage (upval)
		UseSocialCarouselAnalyticsModuleResult.addFriendsPressed(p1.index)
		SocialStopwatchModule.Stopwatch.start(SocialStopwatchModule.Events.AFPUserTileLoadFromHomeCarousel)
		UseNavigationResult.navigate(AppPage.CoHubAddConnections)
	end, { UseNavigationResult })
	ReactModule.useEffect(function()
		-- upvalues: UseSocialCarouselContextModuleResult (copy), ConstantsModule (upval)
		UseSocialCarouselContextModuleResult.onSuccessfulRender(ConstantsModule.ANALYTICS.UI_LOADING_EVENTS.ADD_FRIENDS)
	end, {})
	
	return ReactModule.createElement(AddFriendsTileModule, CryoModule.Dictionary.join(p1, {
		onActivated = UseResult,
		badge = UseNewFriendRequestsCountModuleResult
	}))
end