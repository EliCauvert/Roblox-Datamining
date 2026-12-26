-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.DataHydration)
local FoundationModule = require(Parent.Foundation)
local NavigationModule = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceAnalytics = SharedFlagsModule.FFlagBuildExperienceAnalytics
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local View = FoundationModule.View
local AudienceConfigurationContentModule = require(BuildExperience.Components.GameConfigurations.AudienceConfigurationContent.AudienceConfigurationContent)
local PrivateInvitesPickerContainerModule = require(BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerContainer)
local PrivateInvitesPickerHostModule = require(BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerHost)
local PrivateInvitesManagementContainerModule = require(BuildExperience.Components.GameConfigurations.PrivateInvitesManagement.PrivateInvitesManagementContainer)
local BuildOverflowMenuPageModule = require(script.Parent.BuildOverflowMenuPage)
local OverflowMenuPageShellModule = require(script.Parent.OverflowMenuPageShell)
local TitleDescriptionPageModule = require(BuildExperience.Components.TitleDescriptionPage.TitleDescriptionPage)
local MediaSelectionPageModule = require(BuildExperience.Components.MediaSelectionPage.MediaSelectionPage)
local MonetizationPageContainerModule = require(BuildExperience.Components.MonetizationPage.MonetizationPageContainer)
local FFlagBuildPublishNavigationSheetModule = require(BuildExperience.Flags.FFlagBuildPublishNavigationSheet)
local FFlagBuildExperiencePageImpressionsModule = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)
local UseBuildPageImpressionModule = require(BuildExperience.Telemetry.useBuildPageImpression)
local BuildNavigationParamsModule = require(BuildExperience.utils.BuildNavigationParams)
local UseNavigationFocusFunction = NavigationModule.useNavigationFocus
local GameInfoUtilsModule = require(BuildExperience.utils.GameInfoUtils)
local _ = require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)
local UseBuildPageLayoutModule = require(BuildExperience.utils.useBuildPageLayout)
local UseOnScreenKeyboardVisibleModule = require(BuildExperience.utils.useOnScreenKeyboardVisible)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceEventContextTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildExperienceChatOpenIdModule = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local BuildConfig = {
	BuildPublish = "BuildPublish",
	BuildSettings = "BuildSettings",
	BuildAudience = "BuildAudience",
	BuildPrivateInvitesPicker = "BuildPrivateInvitesPicker",
	BuildPlaytestInviteManagement = "BuildPlaytestInviteManagement",
	BuildTitleDescription = "BuildTitleDescription",
	BuildVersionTitleDescription = "BuildVersionTitleDescription",
	BuildMediaSelection = "BuildMediaSelection",
	BuildMonetization = "BuildMonetization",
	BuildStats = "BuildStats"
}
local Data = {
	publish = BuildConfig.BuildPublish,
	settings = BuildConfig.BuildSettings
}

if FFlagBuildExperienceMonetizationNativeUIModule then
	Data.monetization = BuildConfig.BuildMonetization
end
if FFlagBuildExperienceAnalytics then
	Data.stats = BuildConfig.BuildStats
end
local function normalizeTarget(Target)
	-- upvalues: FFlagBuildExperienceChatOpenIdModule (copy)
	return if Target == nil then nil else {
		universeId = Target.universeId,
		placeId = Target.placeId,
		sessionId = Target.sessionId,
		experienceName = Target.experienceName,
		gameIcon = Target.gameIcon,
		isNewGameTarget = Target.isNewGameTarget,
		chatOpenId = if FFlagBuildExperienceChatOpenIdModule then Target.chatOpenId else nil
	}
end

local function getTargetWithGameInfo(TargetWithGameInfo, UseGameInfoResult, Loading)
	-- upvalues: GameInfoUtilsModule (copy)
	if TargetWithGameInfo == nil then
		return TargetWithGameInfo
	else
		local UseGameInfoResult1 = if GameInfoUtilsModule.isGameInfoReady(UseGameInfoResult) then UseGameInfoResult else nil
		local Creator = if UseGameInfoResult1 then UseGameInfoResult1.creator else nil
		
		return {
			universeId = TargetWithGameInfo.universeId,
			placeId = TargetWithGameInfo.placeId or (if UseGameInfoResult1 then tonumber(UseGameInfoResult1.rootPlaceId) else nil),
			sessionId = TargetWithGameInfo.sessionId,
			experienceName = GameInfoUtilsModule.getGameInfoName(UseGameInfoResult),
			description = if UseGameInfoResult1 then UseGameInfoResult1.description or "" else Loading,
			creatorName = if Creator and Creator.name ~= "" then Creator.name else Loading,
			gameIcon = TargetWithGameInfo.gameIcon,
			isCreatorVerified = if Creator then Creator.hasVerifiedBadge == true else false,
			isNewGameTarget = TargetWithGameInfo.isNewGameTarget
		}
	end
end

local function BuildFullscreenPage(p1)
	-- upvalues: UseBuildPageLayoutModule (copy), ReactModule (copy), FullscreenPageWithSafeArea (copy)
	local UseBuildPageLayoutModuleResult = UseBuildPageLayoutModule()
	
	return ReactModule.createElement(FullscreenPageWithSafeArea, {
		includeStatusBar = true,
		BackgroundColor3 = UseBuildPageLayoutModuleResult.tokens.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = UseBuildPageLayoutModuleResult.tokens.Color.Surface.Surface_0.Transparency,
		includeBottomBar = UseBuildPageLayoutModuleResult.shouldIncludeBottomBar and p1.hideBottomBar ~= true
	}, { Page = p1.pageContent })
end

local function BuildSheetPage(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), View (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(View, {
		tag = "size-full",
		BackgroundColor3 = UseTokensResult.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = UseTokensResult.Color.Surface.Surface_0.Transparency
	}, { Page = p1.pageContent })
end

local function ConfigurationScreen(p1, Page, TestId)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), normalizeTarget (copy), BuildNavigationParamsModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), GameInfoUtilsModule (copy), getTargetWithGameInfo (copy), ReactModule (copy), BuildConfig (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), BuildOverflowMenuPageModule (copy), BuildSheetPage (copy), BuildFullscreenPage (copy), PrivateInvitesPickerHostModule (copy), BuildExperience (copy)
	local Loading = UseLocalizationFunction({ loading = LocalizationStringsModule.BUILD_MENU_LOADING }).loading
	local Navigation = p1.navigation
	local ScreenProps = p1.screenProps or {}
	local NormalizeTargetResult = normalizeTarget(BuildNavigationParamsModule.getTarget(Navigation) or ScreenProps.target)
	
	if FFlagBuildExperiencePageImpressionsModule then
		UseBuildPageImpressionModule(Page, NormalizeTargetResult)
	end
	local UseGameInfoResult = GameInfoUtilsModule.useGameInfo(if NormalizeTargetResult then NormalizeTargetResult.universeId else nil)
	local TargetWithGameInfo = getTargetWithGameInfo(NormalizeTargetResult, UseGameInfoResult, Loading)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	
	if FFlagBuildExperiencePageImpressionsModule then
		UseBuildPageImpressionModule("version-history", TargetWithGameInfo, UseStateResult1 and (TargetWithGameInfo ~= nil and TargetWithGameInfo.placeId ~= nil))
	end
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: ScreenProps (copy), Navigation (copy)
		if ScreenProps.onClose then
			ScreenProps.onClose()
		else
			Navigation.goBack()
		end
	end, { Navigation, ScreenProps.onClose })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: ScreenProps (copy), Navigation (copy), BuildConfig (upval), TargetWithGameInfo (copy)
		if ScreenProps.onOpenAudiencePage then
			ScreenProps.onOpenAudiencePage()
		else
			Navigation.navigate(BuildConfig.BuildAudience, { target = TargetWithGameInfo })
		end
	end, {
		Navigation,
		ScreenProps.onOpenAudiencePage,
		TargetWithGameInfo
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: GameInfoUtilsModule (upval), UseGameInfoResult (copy), ScreenProps (copy), Navigation (copy), BuildConfig (upval), TargetWithGameInfo (copy)
		if not GameInfoUtilsModule.isTitleDescriptionReady(UseGameInfoResult) then return end
		if ScreenProps.onOpenTitleDescriptionPage then
			ScreenProps.onOpenTitleDescriptionPage()
		else
			Navigation.navigate(BuildConfig.BuildTitleDescription, { target = TargetWithGameInfo })
		end
	end, {
		UseGameInfoResult,
		Navigation,
		ScreenProps.onOpenTitleDescriptionPage,
		TargetWithGameInfo
	})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: ScreenProps (copy), Navigation (copy), BuildConfig (upval), TargetWithGameInfo (copy)
		if ScreenProps.onOpenMediaSelectionPage then
			ScreenProps.onOpenMediaSelectionPage()
		else
			Navigation.navigate(BuildConfig.BuildMediaSelection, { target = TargetWithGameInfo })
		end
	end, {
		Navigation,
		ScreenProps.onOpenMediaSelectionPage,
		TargetWithGameInfo
	})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: TargetWithGameInfo (copy), ScreenProps (copy), Navigation (copy), BuildConfig (upval)
		if TargetWithGameInfo == nil or TargetWithGameInfo.placeId == nil then return end
		if ScreenProps.onOpenVersionTitleDescriptionPage then
			ScreenProps.onOpenVersionTitleDescriptionPage()
		else
			Navigation.navigate(BuildConfig.BuildVersionTitleDescription, { target = TargetWithGameInfo })
		end
	end, {
		Navigation,
		ScreenProps.onOpenVersionTitleDescriptionPage,
		TargetWithGameInfo
	})
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: TargetWithGameInfo (copy), ScreenProps (copy), UseStateResult2_1 (copy)
		if TargetWithGameInfo == nil or TargetWithGameInfo.placeId == nil then return end
		if ScreenProps.onOpenVersionHistory then
			ScreenProps.onOpenVersionHistory()
		else
			UseStateResult2_1(true)
		end
	end, { ScreenProps.onOpenVersionHistory, TargetWithGameInfo })
	local UseResult6 = if FFlagBuildExperienceMonetizationNativeUIModule then ReactModule.useCallback(function()
		-- upvalues: Navigation (copy), BuildConfig (upval), TargetWithGameInfo (copy)
		Navigation.navigate(BuildConfig.BuildMonetization, { target = TargetWithGameInfo })
	end, { Navigation, TargetWithGameInfo }) else nil
	local UseResult7 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(false)
	end, {})
	local UseResult8 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), UseResult (copy)
		UseStateResult2_1(false)
		UseResult()
	end, { UseResult })
	local UseResult9 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	local UseResult10 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(false)
	end, {})
	local UseResult11 = ReactModule.useCallback(function()
		-- upvalues: Navigation (copy), BuildConfig (upval), TargetWithGameInfo (copy)
		Navigation.navigate(BuildConfig.BuildPlaytestInviteManagement, { target = TargetWithGameInfo })
	end, { Navigation, TargetWithGameInfo })
	local UseResult12 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), UseResult11 (copy)
		UseStateResult2(false)
		UseResult11()
	end, { UseResult11 })
	local IsSettings = Page == "settings"
	local Element = if TargetWithGameInfo == nil then nil else ReactModule.createElement(BuildOverflowMenuPageModule, {
		page = Page,
		target = TargetWithGameInfo,
		testId = TestId,
		onClose = UseResult,
		onOpenAudiencePage = UseResult1,
		onOpenTitleDescriptionPage = UseResult2,
		onOpenMediaSelectionPage = UseResult3,
		onOpenMonetizationPage = if FFlagBuildExperienceMonetizationNativeUIModule and IsSettings then UseResult6 else nil,
		onOpenVersionTitleDescriptionPage = UseResult4,
		onOpenVersionHistory = UseResult5,
		onOpenPlaytestPicker = if IsSettings then UseResult9 else nil,
		onOpenPlaytestManagement = if IsSettings then UseResult11 else nil,
		showPreviewButton = ScreenProps.showPreviewButton
	})
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		Page = if ScreenProps.onClose then ReactModule.createElement(BuildSheetPage, { pageContent = Element }) else ReactModule.createElement(BuildFullscreenPage, { pageContent = Element }),
		Picker = if UseStateResult and TargetWithGameInfo ~= nil then ReactModule.createElement(PrivateInvitesPickerHostModule, {
			universeId = TargetWithGameInfo.universeId,
			onClose = UseResult10,
			onInvitesSent = UseResult12
		}) else nil,
		VersionHistory = if UseStateResult1 and (TargetWithGameInfo ~= nil and TargetWithGameInfo.placeId ~= nil) then ReactModule.createElement(require(BuildExperience.Components.VersionHistory.VersionHistoryContainer), {
			isOpen = true,
			testId = "build-publish-version-history",
			universeId = TargetWithGameInfo.universeId,
			placeId = TargetWithGameInfo.placeId,
			sessionId = TargetWithGameInfo.sessionId,
			onClose = UseResult7,
			onAgentRollbackStarted = UseResult8
		}) else nil
	})
end

local function resolveSubPageDismiss(Navigation, OnClose) --[[ Line: 340 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: FFlagBuildPublishNavigationSheetModule (copy), BuildNavigationParamsModule (copy)
	return if FFlagBuildPublishNavigationSheetModule and OnClose ~= nil and BuildNavigationParamsModule.getShouldDismissOnBack(Navigation) then OnClose else Navigation.goBack
end

local function BuildTitleDescriptionContent(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), GameInfoUtilsModule (copy), getTargetWithGameInfo (copy), ReactModule (copy), TitleDescriptionPageModule (copy)
	local Loading = UseLocalizationFunction({ loading = LocalizationStringsModule.BUILD_MENU_LOADING }).loading
	local UseGameInfoResult = GameInfoUtilsModule.useGameInfo(p1.target.universeId)
	
	if not GameInfoUtilsModule.isTitleDescriptionReady(UseGameInfoResult) then
		return nil
	end
	local TargetWithGameInfo = getTargetWithGameInfo(p1.target, UseGameInfoResult, Loading)
	
	if TargetWithGameInfo == nil then
		return nil
	else
		return ReactModule.createElement(TitleDescriptionPageModule, {
			universeId = TargetWithGameInfo.universeId,
			titleText = TargetWithGameInfo.experienceName or Loading,
			descriptionText = TargetWithGameInfo.description or "",
			onBack = p1.onBack,
			testId = p1.testId
		})
	end
end

return {
	Screens = BuildConfig,
	SCREEN_BY_PAGE = Data,
	BuildPublishScreen = function(p1)
		-- upvalues: ConfigurationScreen (copy)
		return ConfigurationScreen(p1, "publish", "BuildPage.publish.Page")
	end,
	BuildSettingsScreen = function(p1)
		-- upvalues: ConfigurationScreen (copy)
		return ConfigurationScreen(p1, "settings", "BuildPage.settings.Page")
	end,
	BuildMonetizationScreen = function(p1)
		-- upvalues: normalizeTarget (copy), BuildNavigationParamsModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), FFlagBuildPublishNavigationSheetModule (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), FFlagBuildExperienceComposerDictationModule (copy), UseNavigationFocusFunction (copy), ReactModule (copy), MonetizationPageContainerModule (copy), BuildSheetPage (copy), BuildFullscreenPage (copy), resolveSubPageDismiss (copy)
		local Navigation = p1.navigation
		local ScreenProps = p1.screenProps or {}
		local NormalizeTargetResult = normalizeTarget(BuildNavigationParamsModule.getTarget(Navigation) or ScreenProps.target)
		
		if FFlagBuildExperiencePageImpressionsModule then
			UseBuildPageImpressionModule("monetization", NormalizeTargetResult)
		end
		local OnClose = ScreenProps.onClose
		local ResolveSubPageDismissResult = resolveSubPageDismiss(Navigation, OnClose)
		local Element = ReactModule.createElement(MonetizationPageContainerModule, {
			onClose = ResolveSubPageDismissResult,
			onComposerActivated = (if FFlagBuildExperienceMonetizationNativeUIModule and ScreenProps.onClose == nil then p1.onComposerActivated else ScreenProps.onClose) or ResolveSubPageDismissResult,
			isDictationSurfaceVisible = if FFlagBuildExperienceComposerDictationModule then UseNavigationFocusFunction() else nil,
			placeId = if NormalizeTargetResult == nil then nil else NormalizeTargetResult.placeId,
			sessionId = if NormalizeTargetResult == nil then nil else NormalizeTargetResult.sessionId,
			universeId = if NormalizeTargetResult == nil then nil else NormalizeTargetResult.universeId
		})
		
		return if ScreenProps.onClose then ReactModule.createElement(BuildSheetPage, { pageContent = Element }) else ReactModule.createElement(BuildFullscreenPage, { pageContent = Element })
	end,
	BuildStatsScreen = function(p1)
		-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), normalizeTarget (copy), BuildNavigationParamsModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), ReactModule (copy), BuildExperience (copy), OverflowMenuPageShellModule (copy), FFlagBuildExperienceEventContextTelemetryModule (copy), BuildSheetPage (copy), BuildFullscreenPage (copy)
		local Stats = UseLocalizationFunction({ stats = LocalizationStringsModule.BUILD_MENU_STATS }).stats
		local Navigation = p1.navigation
		local ScreenProps = p1.screenProps or {}
		local NormalizeTargetResult = normalizeTarget(BuildNavigationParamsModule.getTarget(Navigation) or ScreenProps.target)
		
		if FFlagBuildExperiencePageImpressionsModule then
			UseBuildPageImpressionModule("stats", NormalizeTargetResult)
		end
		local UseResult = ReactModule.useCallback(function()
			-- upvalues: ScreenProps (copy), Navigation (copy)
			if ScreenProps.onClose then
				ScreenProps.onClose()
			else
				Navigation.goBack()
			end
		end, { Navigation, ScreenProps.onClose })
		local UseResult1 = ReactModule.useCallback(function(InitialPrompt)
			-- upvalues: ScreenProps (copy), Navigation (copy), BuildNavigationParamsModule (upval), NormalizeTargetResult (copy)
			if ScreenProps.onOpenChat == nil then
				Navigation.navigate(BuildNavigationParamsModule.BUILD_CHAT_SCREEN, {
					target = NormalizeTargetResult,
					initialPrompt = InitialPrompt
				})
			else
				ScreenProps.onOpenChat(InitialPrompt)
			end
		end, {
			Navigation,
			ScreenProps.onOpenChat,
			NormalizeTargetResult
		})
		local AnalyticsOverviewModule = require(BuildExperience.Components.Analytics.Overview.AnalyticsOverview)
		local Element = if NormalizeTargetResult == nil then nil else ReactModule.createElement(OverflowMenuPageShellModule, {
			testId = "BuildPage.stats.Page",
			scrollPerformanceIntervalName = "LuaApp_Build_Stats_Scroll",
			title = Stats,
			onClose = UseResult,
			content = ReactModule.createElement(AnalyticsOverviewModule, {
				universeId = NormalizeTargetResult.universeId,
				placeId = if FFlagBuildExperienceEventContextTelemetryModule then NormalizeTargetResult.placeId else nil,
				conversationId = if FFlagBuildExperienceEventContextTelemetryModule then NormalizeTargetResult.sessionId else nil,
				onOpenChat = UseResult1
			})
		})
		
		if ScreenProps.onClose then
			return ReactModule.createElement(BuildSheetPage, { pageContent = Element })
		else
			return ReactModule.createElement(BuildFullscreenPage, { pageContent = Element })
		end
	end,
	BuildAudienceScreen = function(p1)
		-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), normalizeTarget (copy), BuildNavigationParamsModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), ReactModule (copy), OverflowMenuPageShellModule (copy), AudienceConfigurationContentModule (copy), BuildSheetPage (copy), BuildFullscreenPage (copy)
		local UseLocalizationResult = UseLocalizationFunction({ audience = LocalizationStringsModule.BUILD_MENU_AUDIENCE })
		local Navigation = p1.navigation
		local ScreenProps = p1.screenProps or {}
		local NormalizeTargetResult = normalizeTarget(BuildNavigationParamsModule.getTarget(Navigation) or ScreenProps.target)
		
		if FFlagBuildExperiencePageImpressionsModule then
			UseBuildPageImpressionModule("audience", NormalizeTargetResult)
		end
		local UseResult = ReactModule.useCallback(function()
			-- upvalues: Navigation (copy)
			Navigation.goBack()
		end, { Navigation })
		local Element = if NormalizeTargetResult == nil then nil else ReactModule.createElement(OverflowMenuPageShellModule, {
			testId = "BuildPage.audience.Page",
			scrollPerformanceIntervalName = "LuaApp_Build_Audience_Scroll",
			title = UseLocalizationResult.audience,
			onClose = UseResult,
			content = ReactModule.createElement(AudienceConfigurationContentModule, { universeId = NormalizeTargetResult.universeId })
		})
		
		if ScreenProps.onClose then
			return ReactModule.createElement(BuildSheetPage, { pageContent = Element })
		else
			return ReactModule.createElement(BuildFullscreenPage, { pageContent = Element })
		end
	end,
	BuildPrivateInvitesPickerScreen = function(p1)
		-- upvalues: normalizeTarget (copy), BuildNavigationParamsModule (copy), ReactModule (copy), PrivateInvitesPickerContainerModule (copy)
		local Navigation = p1.navigation
		local ScreenProps = p1.screenProps or {}
		local NormalizeTargetResult = normalizeTarget(BuildNavigationParamsModule.getTarget(Navigation) or ScreenProps.target)
		local UseResult = ReactModule.useCallback(function()
			-- upvalues: ScreenProps (copy), Navigation (copy)
			if ScreenProps.onClose then
				ScreenProps.onClose()
			else
				Navigation.goBack()
			end
		end, { Navigation, ScreenProps.onClose })
		
		if NormalizeTargetResult == nil then
			return nil
		else
			return ReactModule.createElement(PrivateInvitesPickerContainerModule, {
				universeId = NormalizeTargetResult.universeId,
				onClose = UseResult,
				onInvitesSent = UseResult
			})
		end
	end,
	BuildPlaytestInviteManagementScreen = function(p1)
		-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), normalizeTarget (copy), BuildNavigationParamsModule (copy), ReactModule (copy), OverflowMenuPageShellModule (copy), PrivateInvitesManagementContainerModule (copy), BuildSheetPage (copy), BuildFullscreenPage (copy), PrivateInvitesPickerHostModule (copy)
		local PageTitle = UseLocalizationFunction({
			pageTitle = LocalizationStringsModule.PRIVATE_INVITES_PAGE_TITLE
		}).pageTitle
		local Navigation = p1.navigation
		local ScreenProps = p1.screenProps or {}
		local NormalizeTargetResult = normalizeTarget(BuildNavigationParamsModule.getTarget(Navigation) or ScreenProps.target)
		local UseStateResult, UseStateResult2 = ReactModule.useState(false)
		local UseResult = ReactModule.useCallback(function()
			-- upvalues: Navigation (copy)
			Navigation.goBack()
		end, { Navigation })
		local UseResult1 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(true)
		end, {})
		local UseResult2 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end, {})
		local Element = if NormalizeTargetResult == nil then nil else ReactModule.createElement(OverflowMenuPageShellModule, {
			testId = "BuildPage.playtestInviteManagement.Page",
			title = PageTitle,
			onClose = UseResult,
			content = ReactModule.createElement(PrivateInvitesManagementContainerModule, {
				universeId = NormalizeTargetResult.universeId,
				onOpenInvitePicker = UseResult1
			})
		})
		
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			Page = if ScreenProps.onClose then ReactModule.createElement(BuildSheetPage, { pageContent = Element }) else ReactModule.createElement(BuildFullscreenPage, { pageContent = Element }),
			Picker = if UseStateResult and NormalizeTargetResult ~= nil then ReactModule.createElement(PrivateInvitesPickerHostModule, {
				universeId = NormalizeTargetResult.universeId,
				onClose = UseResult2,
				onInvitesSent = UseResult2
			}) else nil
		})
	end,
	BuildTitleDescriptionScreen = function(p1)
		-- upvalues: normalizeTarget (copy), BuildNavigationParamsModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), UseOnScreenKeyboardVisibleModule (copy), ReactModule (copy), BuildTitleDescriptionContent (copy), FFlagBuildPublishNavigationSheetModule (copy), BuildSheetPage (copy), BuildFullscreenPage (copy), resolveSubPageDismiss (copy)
		local Navigation = p1.navigation
		local ScreenProps = p1.screenProps or {}
		local NormalizeTargetResult = normalizeTarget(BuildNavigationParamsModule.getTarget(Navigation) or ScreenProps.target)
		
		if FFlagBuildExperiencePageImpressionsModule then
			UseBuildPageImpressionModule("title-description", NormalizeTargetResult)
		end
		local UseOnScreenKeyboardVisibleModuleResult = UseOnScreenKeyboardVisibleModule()
		local PageContent = nil
		
		if NormalizeTargetResult == nil then
			PageContent = nil
		else
			local OnClose = ScreenProps.onClose
			PageContent = ReactModule.createElement(BuildTitleDescriptionContent, {
				testId = "BuildPage.titleDescription.Page",
				target = NormalizeTargetResult,
				onBack = resolveSubPageDismiss(Navigation, OnClose)
			})
		end
		if ScreenProps.onClose then
			return ReactModule.createElement(BuildSheetPage, { pageContent = PageContent })
		else
			return ReactModule.createElement(BuildFullscreenPage, {
				hideBottomBar = UseOnScreenKeyboardVisibleModuleResult,
				pageContent = PageContent
			})
		end
	end,
	BuildVersionTitleDescriptionScreen = function(p1)
		-- upvalues: normalizeTarget (copy), BuildNavigationParamsModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), UseOnScreenKeyboardVisibleModule (copy), ReactModule (copy), BuildExperience (copy), FFlagBuildPublishNavigationSheetModule (copy), BuildSheetPage (copy), BuildFullscreenPage (copy), resolveSubPageDismiss (copy)
		local Navigation = p1.navigation
		local ScreenProps = p1.screenProps or {}
		local NormalizeTargetResult = normalizeTarget(BuildNavigationParamsModule.getTarget(Navigation) or ScreenProps.target)
		
		if FFlagBuildExperiencePageImpressionsModule then
			UseBuildPageImpressionModule("version-title-description", NormalizeTargetResult)
		end
		local UseOnScreenKeyboardVisibleModuleResult = UseOnScreenKeyboardVisibleModule()
		local PageContent = nil
		
		if NormalizeTargetResult == nil or NormalizeTargetResult.placeId == nil then
			PageContent = nil
		else
			local OnClose = ScreenProps.onClose
			PageContent = ReactModule.createElement(require(BuildExperience.Components.VersionTitleDescriptionPage.VersionTitleDescriptionPageContainer), {
				testId = "BuildPage.versionTitleDescription.Page",
				placeId = NormalizeTargetResult.placeId,
				onBack = resolveSubPageDismiss(Navigation, OnClose)
			})
		end
		if ScreenProps.onClose then
			return ReactModule.createElement(BuildSheetPage, { pageContent = PageContent })
		else
			return ReactModule.createElement(BuildFullscreenPage, {
				hideBottomBar = UseOnScreenKeyboardVisibleModuleResult,
				pageContent = PageContent
			})
		end
	end,
	BuildMediaSelectionScreen = function(p1)
		-- upvalues: BuildNavigationParamsModule (copy), FFlagBuildExperiencePageImpressionsModule (copy), UseBuildPageImpressionModule (copy), FFlagBuildPublishNavigationSheetModule (copy), ReactModule (copy), MediaSelectionPageModule (copy), BuildSheetPage (copy), BuildFullscreenPage (copy), resolveSubPageDismiss (copy)
		local Navigation = p1.navigation
		local ScreenProps = p1.screenProps or {}
		local Target = BuildNavigationParamsModule.getTarget(Navigation)
		
		if FFlagBuildExperiencePageImpressionsModule then
			UseBuildPageImpressionModule("media-selection", Target)
		end
		local OnClose = ScreenProps.onClose
		local ResolveSubPageDismissResult = resolveSubPageDismiss(Navigation, OnClose)
		local Element = if Target == nil or Target.universeId == nil then nil else ReactModule.createElement(MediaSelectionPageModule, {
			onClose = ResolveSubPageDismissResult,
			universeId = Target.universeId
		})
		
		if ScreenProps.onClose then
			return ReactModule.createElement(BuildSheetPage, { pageContent = Element })
		else
			return ReactModule.createElement(BuildFullscreenPage, { pageContent = Element })
		end
	end
}