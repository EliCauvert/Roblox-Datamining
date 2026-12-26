-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local HttpService = game:GetService("HttpService")
local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local ReactModule = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UseStyleFunction = require(Parent.UIBlox).Core.Style.useStyle
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local SocialPersonalizationSurfaceKeys = require(Parent.SocialCommon).Enums.SocialPersonalizationSurfaceKeys
local UserSearchHeaderBarModule = require(UserSearch.Components.UserSearchHeaderBar)
local AnalyticsModule = require(UserSearch.Analytics)
local FFlagUserSearchResultsHeaderEnabled = require(Parent.SharedFlags).FFlagUserSearchResultsHeaderEnabled
local EventNames = AnalyticsModule.EventNames
local UseUserSearchAnalyticsFunction = AnalyticsModule.useUserSearchAnalytics
local FriendsAddFriendsSearch = SocialPersonalizationSurfaceKeys.Friends_AddFriends_Search

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseStyleFunction (copy), FFlagUserSearchResultsHeaderEnabled (copy), UseLocalizationFunction (copy), FriendsAddFriendsSearch (copy), ReactModule (copy), HttpService (copy), UseUserSearchAnalyticsFunction (copy), EventNames (copy), AppPage (copy), FullscreenPageWithSafeArea (copy), UserSearchHeaderBarModule (copy)
	local RenderUserSearchResultsFunction = p1.renderUserSearchResults
	local UseNavigationResult = UseNavigationFunction()
	local UseStyleResult = UseStyleFunction()
	local Tokens = UseStyleResult.Tokens
	local SearchKeywordParam = UseNavigationResult.getParam("searchKeyword")
	local ShouldShowUserSearchLandingPageParam = UseNavigationResult.getParam("shouldShowUserSearchLandingPage")
	local EntryPointParam = UseNavigationResult.getParam("entryPoint")
	local UseLocalizationResult = if FFlagUserSearchResultsHeaderEnabled then UseLocalizationFunction({
		resultsHeaderTitle = "Feature.PlayerSearchResults.Heading.SearchResults"
	}) else nil
	local ResultsHeaderTitle = if FFlagUserSearchResultsHeaderEnabled then UseLocalizationResult.resultsHeaderTitle else nil
	local PersonalizationSettingsSurfaceKeyParam = if FFlagUserSearchResultsHeaderEnabled then UseNavigationResult.getParam("personalizationSettingsSurfaceKey") or FriendsAddFriendsSearch else nil
	local UseRefResult = ReactModule.useRef(HttpService:GenerateGUID(false))
	local UseUserSearchAnalyticsResult = UseUserSearchAnalyticsFunction({
		currentPage = EntryPointParam,
		userSearchSessionId = UseRefResult.current
	})
	ReactModule.useEffect(function()
		-- upvalues: ShouldShowUserSearchLandingPageParam (copy), UseUserSearchAnalyticsResult (copy), EventNames (upval)
		if ShouldShowUserSearchLandingPageParam then
			UseUserSearchAnalyticsResult.fireAnalyticsEvent(EventNames.UserSearchBarOpen)
		end
	end, {})
	local UseResult = ReactModule.useCallback(function(Kwd)
		-- upvalues: UseNavigationResult (copy), AppPage (upval), EntryPointParam (copy), FFlagUserSearchResultsHeaderEnabled (upval), PersonalizationSettingsSurfaceKeyParam (copy), UseUserSearchAnalyticsResult (copy), EventNames (upval)
		UseNavigationResult.replace(AppPage.UserSearch, {
			searchKeyword = Kwd,
			entryPoint = EntryPointParam,
			personalizationSettingsSurfaceKey = if FFlagUserSearchResultsHeaderEnabled then PersonalizationSettingsSurfaceKeyParam else nil
		})
		UseUserSearchAnalyticsResult.fireAnalyticsEvent(EventNames.UserSearchBarSubmit, { kwd = Kwd })
	end, {
		EntryPointParam,
		if FFlagUserSearchResultsHeaderEnabled then PersonalizationSettingsSurfaceKeyParam else nil
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (copy), UseUserSearchAnalyticsResult (copy), EventNames (upval)
		UseNavigationResult.pop()
		UseUserSearchAnalyticsResult.fireAnalyticsEvent(EventNames.UserSearchBarCancel)
	end, {})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: RenderUserSearchResultsFunction (copy), SearchKeywordParam (copy), ShouldShowUserSearchLandingPageParam (copy), UseRefResult (copy), FFlagUserSearchResultsHeaderEnabled (upval), ResultsHeaderTitle (copy), PersonalizationSettingsSurfaceKeyParam (copy)
		return RenderUserSearchResultsFunction({
			searchKeyword = SearchKeywordParam,
			shouldShowUserSearchLandingPage = ShouldShowUserSearchLandingPageParam,
			searchUuid = UseRefResult.current,
			resultsHeaderTitle = if FFlagUserSearchResultsHeaderEnabled then ResultsHeaderTitle else nil,
			personalizationSettingsSurfaceKey = if FFlagUserSearchResultsHeaderEnabled then PersonalizationSettingsSurfaceKeyParam else nil
		})
	end, {
		SearchKeywordParam,
		ShouldShowUserSearchLandingPageParam,
		UseRefResult,
		if FFlagUserSearchResultsHeaderEnabled then ResultsHeaderTitle else nil,
		if FFlagUserSearchResultsHeaderEnabled then PersonalizationSettingsSurfaceKeyParam else nil
	})
	
	return ReactModule.createElement(FullscreenPageWithSafeArea, {
		includeStatusBar = true,
		BackgroundColor3 = UseStyleResult.Theme.BackgroundDefault.Color,
		BackgroundTransparency = UseStyleResult.Theme.BackgroundDefault.Transparency,
		buttonRef = p1.containerRef
	}, {
		UserSearchHeaderBar = ReactModule.createElement(UserSearchHeaderBarModule, {
			searchKeyword = SearchKeywordParam,
			focusOnSearchInput = ShouldShowUserSearchLandingPageParam,
			onSubmitSearch = UseResult,
			onBackClick = UseResult1,
			headerHeight = Tokens.Size.Size_1200
		}),
		PageContent = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 0, 0, Tokens.Size.Size_1200),
			Size = UDim2.new(1, 0, 1, -Tokens.Size.Size_1200)
		}, { UserSearchPage = UseMemoResult })
	})
end