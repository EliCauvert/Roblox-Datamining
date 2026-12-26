-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Leaderboards = script:FindFirstAncestor("Leaderboards")
local Parent = Leaderboards.Parent
local _ = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local SduiPageEntryPoint = SduiSharedUtilitiesModule.SduiPageEntryPoint
local UsePageScopeRefFunction = SduiSharedUtilitiesModule.usePageScopeRef
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FFlagSplitPaneLeaderboardSeeAllSupportRegion = require(Parent.SharedFlags).FFlagSplitPaneLeaderboardSeeAllSupportRegion
local PaneHostContext = if FFlagSplitPaneLeaderboardSeeAllSupportRegion then require(Parent.SplitPane).PaneHostContext else nil
local FetchExperienceLeaderboardSeeAllPageIfNeededModule = require(Leaderboards.ExperienceLeaderboardSeeAllPage.fetchExperienceLeaderboardSeeAllPageIfNeeded)
local GetExperienceLeaderboardSeeAllPageKeyModule = require(Leaderboards.ExperienceLeaderboardSeeAllPage.getExperienceLeaderboardSeeAllPageKey)

local function getFromPropsOrNavigationParams(p1, p2) --[[ Line: 42 | Recovered 2 calls inlined by the compiler ]]
	return p1[p2] or p1.navigation and p1.navigation.getParam(p2)
end

return ReactModule.memo(function(p1)
	-- upvalues: GetExperienceLeaderboardSeeAllPageKeyModule (copy), UsePageScopeRefFunction (copy), UseLocalizationFunction (copy), FFlagSplitPaneLeaderboardSeeAllSupportRegion (copy), ReactModule (copy), PaneHostContext (copy), SduiLoadTimer (copy), FetchExperienceLeaderboardSeeAllPageIfNeededModule (copy), SduiPageEntryPoint (copy), CompositionTags (copy), getFromPropsOrNavigationParams (copy)
	local UniverseId = getFromPropsOrNavigationParams(p1, "universeId")
	local InitialTab = getFromPropsOrNavigationParams(p1, "initialTab")
	local ExperienceLeaderboardSeeAllPageKeyModule = GetExperienceLeaderboardSeeAllPageKeyModule(UniverseId)
	UsePageScopeRefFunction(ExperienceLeaderboardSeeAllPageKeyModule)
	local UseLocalizationResult = UseLocalizationFunction({ pageTitle = "Feature.Leaderboards.Heading.Leaderboard" })
	local UseContextResult = if FFlagSplitPaneLeaderboardSeeAllSupportRegion then ReactModule.useContext(PaneHostContext) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), SduiLoadTimer (upval)
		return (if p1.pageTimer then p1.pageTimer else p1.navigation and p1.navigation.getParam("pageTimer")) or SduiLoadTimer.createLoadTimer("ExperienceLeaderboardSeeAll")
	end, { ExperienceLeaderboardSeeAllPageKeyModule })
	ReactModule.useEffect(function()
		-- upvalues: UniverseId (copy), FetchExperienceLeaderboardSeeAllPageIfNeededModule (upval), InitialTab (copy), UseMemoResult (copy)
		if UniverseId then
			FetchExperienceLeaderboardSeeAllPageIfNeededModule(UniverseId, InitialTab, UseMemoResult)
		end
	end, { UniverseId, InitialTab, UseMemoResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UniverseId (copy), SduiLoadTimer (upval), FetchExperienceLeaderboardSeeAllPageIfNeededModule (upval), InitialTab (copy)
		if UniverseId then
			local ExperienceLeaderboardSeeAll = SduiLoadTimer.createLoadTimer("ExperienceLeaderboardSeeAll")
			ExperienceLeaderboardSeeAll.start("refresh")
			FetchExperienceLeaderboardSeeAllPageIfNeededModule(UniverseId, InitialTab, ExperienceLeaderboardSeeAll, true)
		end
	end, { UniverseId, InitialTab })
	
	if UniverseId == nil then
		return nil
	else
		return ReactModule.createElement(SduiPageEntryPoint, {
			appPage = "ExperienceLeaderboardSeeAll",
			includeNavigationHeaderBar = true,
			configKey = ExperienceLeaderboardSeeAllPageKeyModule,
			pageTimer = UseMemoResult,
			navButtonType = if FFlagSplitPaneLeaderboardSeeAllSupportRegion and UseContextResult ~= nil and UseContextResult.isHostCloseVisible then "none" else nil,
			pageTitle = UseLocalizationResult.pageTitle,
			refresh = UseResult,
			layoutTag = CompositionTags.Layout.Detail,
			contentTag = CompositionTags.ContentRegion.Body
		})
	end
end)