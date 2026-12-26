-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local _ = require(Parent.DataHydration.CreatorAgentChat)
local CreateBuildHomeTabStoreModule = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
local GetBuildHomeTabStoreModule = require(BuildExperience.Stores.GetBuildHomeTabStore)
local GetSearchQueryStoreModule = require(BuildExperience.Stores.GetSearchQueryStore)
local _ = require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local UseBuildHomeTabsPageLayoutModule = require(script.Parent.useBuildHomeTabsPageLayout)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceHomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildUpdatedSearchUXForGAModule = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local FFlagBuildExperienceUnreadServiceModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildInspirationTabModule = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local BuildHomeTab = CreateBuildHomeTabStoreModule.BUILD_HOME_TAB
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local StatusIndicatorVariant = FoundationModule.Enums.StatusIndicatorVariant

return function(p1)
	-- upvalues: GetBuildHomeTabStoreModule (copy), FFlagBuildUpdatedSearchUXForGAModule (copy), GetSearchQueryStoreModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildInspirationTabModule (copy), FFlagBuildExperienceUnreadServiceModule (copy), ReactModule (copy), BuildHomeTab (copy), StatusIndicatorVariant (copy), FFlagBuildExperienceHomeTelemetryModule (copy), SendBuildExperienceEventModule (copy), UseBuildHomeTabsPageLayoutModule (copy)
	local TabStore = p1.tabStore or GetBuildHomeTabStoreModule()
	local UseTabResult = TabStore.useTab()
	local UseIsSearchActiveResult = if FFlagBuildUpdatedSearchUXForGAModule then nil else (p1.searchQueryStore or GetSearchQueryStoreModule()).useIsSearchActive()
	local UseLocalizationResult = UseLocalizationFunction({
		games = LocalizationStringsModule.BUILD_HOME_TAB_GAMES,
		previews = LocalizationStringsModule.BUILD_HOME_TAB_PREVIEWS,
		inspiration = if FFlagBuildInspirationTabModule then LocalizationStringsModule.BUILD_HOME_TAB_INSPIRATION else nil
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: BuildHomeTab (upval), UseLocalizationResult (copy), FFlagBuildExperienceUnreadServiceModule (upval), p1 (copy), StatusIndicatorVariant (upval), FFlagBuildInspirationTabModule (upval)
		local List = {
			{
				id = BuildHomeTab.Games,
				text = UseLocalizationResult.games
			},
			{
				id = BuildHomeTab.Previews,
				text = UseLocalizationResult.previews
			}
		}
		
		if FFlagBuildExperienceUnreadServiceModule and p1.unreadSummary ~= nil then
			if p1.unreadSummary.hasUnreadGames then
				List[1].indicator = { variant = StatusIndicatorVariant.Emphasis }
			end
			if p1.unreadSummary.hasUnreadPlaytests then
				List[2].indicator = { variant = StatusIndicatorVariant.Emphasis }
			end
		end
		if FFlagBuildInspirationTabModule then
			table.insert(List, {
				id = BuildHomeTab.Inspiration,
				text = UseLocalizationResult.inspiration
			})
		end
		return List
	end, {
		UseLocalizationResult.games,
		UseLocalizationResult.previews,
		UseLocalizationResult.inspiration or false,
		if FFlagBuildExperienceUnreadServiceModule then p1.unreadSummary or false else nil
	})
	local UseResult = ReactModule.useCallback(function(Inspiration)
		-- upvalues: BuildHomeTab (upval), FFlagBuildInspirationTabModule (upval), FFlagBuildExperienceHomeTelemetryModule (upval), SendBuildExperienceEventModule (upval), TabStore (copy)
		if Inspiration ~= BuildHomeTab.Games and Inspiration ~= BuildHomeTab.Previews and Inspiration ~= BuildHomeTab.Inspiration then return end
		if Inspiration == BuildHomeTab.Inspiration and not FFlagBuildInspirationTabModule then return end
		if FFlagBuildExperienceHomeTelemetryModule then
			SendBuildExperienceEventModule("TAB_CLICK", {}, { context = "build_home", tab = tostring(Inspiration) })
		end
		TabStore.setTab(Inspiration)
	end, { TabStore })
	local NoUseIsSearchActiveResult = if FFlagBuildUpdatedSearchUXForGAModule then nil else not UseIsSearchActiveResult
	local UseTabResult1 = if FFlagBuildUpdatedSearchUXForGAModule or NoUseIsSearchActiveResult then UseTabResult else BuildHomeTab.Games
	local UseBuildHomeTabsPageLayoutModuleResult = UseBuildHomeTabsPageLayoutModule({
		tabs = UseMemoResult,
		activeTab = UseTabResult1,
		showTabs = if FFlagBuildUpdatedSearchUXForGAModule then nil else NoUseIsSearchActiveResult
	})
	
	if FFlagBuildExperienceHomeTelemetryModule then
		local IsIsFocused: boolean = if FFlagBuildUpdatedSearchUXForGAModule then p1.isFocused ~= false else NoUseIsSearchActiveResult and p1.isFocused ~= false
		ReactModule.useEffect(function()
			-- upvalues: IsIsFocused (copy), UseTabResult1 (copy), SendBuildExperienceEventModule (upval)
			if IsIsFocused then
				SendBuildExperienceEventModule("TAB_IMPRESSION", {}, { context = "build_home", tab = UseTabResult1 })
			end
		end, { UseTabResult1, IsIsFocused })
	end
	return {
		showTabs = if FFlagBuildUpdatedSearchUXForGAModule then nil else NoUseIsSearchActiveResult,
		activeTab = UseTabResult1,
		tabs = UseMemoResult,
		onTabActivated = UseResult,
		pageOffset = UseBuildHomeTabsPageLayoutModuleResult.pageOffset,
		tabOrder = UseBuildHomeTabsPageLayoutModuleResult.tabOrder
	}
end