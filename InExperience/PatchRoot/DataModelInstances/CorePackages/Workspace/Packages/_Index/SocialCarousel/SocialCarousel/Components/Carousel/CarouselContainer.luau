local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local ReactModule = require(Parent.React)
local CarouselModule = require(script.Parent.Carousel)
local UseSocialCarouselAnalyticsModule = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local UseTilesSeenCollectionModule = require(SocialCarousel.Analytics.useTilesSeenCollection)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local FFlagShowRequestsInCarouselForAllUsers = require(Parent.SharedFlags).FFlagShowRequestsInCarouselForAllUsers

return function(p1)
	-- upvalues: UseSocialCarouselAnalyticsModule (copy), UseTilesSeenCollectionModule (copy), UseNavigationFunction (copy), ReactModule (copy), AppPage (copy), CarouselModule (copy), FFlagShowRequestsInCarouselForAllUsers (copy)
	local UseSocialCarouselAnalyticsModuleResult = UseSocialCarouselAnalyticsModule()
	local UseTilesSeenCollectionModuleResult = UseTilesSeenCollectionModule()
	local UseNavigationResult = UseNavigationFunction()
	local UseRefResult = ReactModule.useRef({ startIndex = 1, endIndex = 1 })
	local UseResult = ReactModule.useCallback(function(p2, p3, p4)
		-- upvalues: UseRefResult (copy), UseTilesSeenCollectionModuleResult (copy)
		local Current = UseRefResult.current
		
		if Current.startIndex <= p3 and p3 <= Current.endIndex then
			UseTilesSeenCollectionModuleResult.addTileToCollection(p2, p3, p4)
		end
	end, { UseTilesSeenCollectionModuleResult })
	
	return ReactModule.createElement(CarouselModule, {
		onActivateHeader = ReactModule.useCallback(function()
			-- upvalues: UseSocialCarouselAnalyticsModuleResult (copy), UseNavigationResult (copy), AppPage (upval)
			UseSocialCarouselAnalyticsModuleResult.friendsHeaderPressed()
			UseNavigationResult.navigate(AppPage.CoHubMyConnections)
		end, { UseNavigationResult }),
		onTileContentChanged = if FFlagShowRequestsInCarouselForAllUsers then nil else UseResult,
		appCompositionEnabled = p1.appCompositionEnabled,
		carouselFrameRef = if FFlagShowRequestsInCarouselForAllUsers then p1.carouselFrameRef else nil
	})
end