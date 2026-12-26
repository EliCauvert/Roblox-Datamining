-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local ReactModule = require(Parent.React)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local CarouselModule = require(script.Parent.Carousel)
local NavigationModule = require(Parent.Navigation)
local UseSocialCarouselAnalyticsModule = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local UseTilesSeenCollectionModule = require(SocialCarousel.Analytics.useTilesSeenCollection)
local AppPage = RobloxAppEnumsModule.AppPage
local UseNavigationFunction = NavigationModule.useNavigation
local FFlagShowRequestsInCarouselForAllUsers = require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers

return function(p1)
	-- upvalues: UseSocialCarouselAnalyticsModule (copy), UseTilesSeenCollectionModule (copy), UseNavigationFunction (copy), ReactModule (copy), AppPage (copy), CarouselModule (copy), FFlagShowRequestsInCarouselForAllUsers (copy)
	local UseSocialCarouselAnalyticsModuleResult = UseSocialCarouselAnalyticsModule()
	local UseTilesSeenCollectionModuleResult = UseTilesSeenCollectionModule()
	local UseNavigationResult = UseNavigationFunction()
	local UseRefResult = ReactModule.useRef({ startIndex = 1, endIndex = 1 })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseSocialCarouselAnalyticsModuleResult (copy), UseNavigationResult (copy), AppPage (upval)
		UseSocialCarouselAnalyticsModuleResult.friendsHeaderPressed()
		UseNavigationResult.navigate(AppPage.CoHubMyConnections)
	end, { UseNavigationResult })
	local UseResult1 = ReactModule.useCallback(function(p2, p3, p4)
		-- upvalues: UseRefResult (copy), UseTilesSeenCollectionModuleResult (copy)
		local Current = UseRefResult.current
		
		if Current.startIndex <= p3 and p3 <= Current.endIndex then
			UseTilesSeenCollectionModuleResult.addTileToCollection(p2, p3, p4)
		end
	end, { UseTilesSeenCollectionModuleResult })
	
	return ReactModule.createElement(CarouselModule, {
		onActivateHeader = UseResult,
		onTileContentChanged = if FFlagShowRequestsInCarouselForAllUsers then nil else UseResult1,
		appCompositionEnabled = p1.appCompositionEnabled,
		carouselFrameRef = if FFlagShowRequestsInCarouselForAllUsers then p1.carouselFrameRef else nil
	})
end