-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Badges = script:FindFirstAncestor("Badges")
local Parent = Badges.Parent
local _ = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local SduiPageEntryPoint = SduiSharedUtilitiesModule.SduiPageEntryPoint
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FFlagSplitPaneBadgesSeeAllSupportRegion = require(Parent.SharedFlags).FFlagSplitPaneBadgesSeeAllSupportRegion
local PaneHostContext = if FFlagSplitPaneBadgesSeeAllSupportRegion then require(Parent.SplitPane).PaneHostContext else nil
local FetchBadgesSeeAllPageIfNeededModule = require(Badges.BadgesSeeAllPage.fetchBadgesSeeAllPageIfNeeded)
local GetBadgesSeeAllPageKeyModule = require(Badges.BadgesSeeAllPage.getBadgesSeeAllPageKey)

local function getFromPropsOrNavigationParams(p1, p2) --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	return p1[p2] or p1.navigation and p1.navigation.getParam(p2)
end

return ReactModule.memo(function(p1)
	-- upvalues: GetBadgesSeeAllPageKeyModule (copy), UseLocalizationFunction (copy), FFlagSplitPaneBadgesSeeAllSupportRegion (copy), ReactModule (copy), PaneHostContext (copy), SduiLoadTimer (copy), FetchBadgesSeeAllPageIfNeededModule (copy), SduiPageEntryPoint (copy), CompositionTags (copy), getFromPropsOrNavigationParams (copy)
	local UniverseId = getFromPropsOrNavigationParams(p1, "universeId")
	local BadgesSeeAllPageKeyModule = GetBadgesSeeAllPageKeyModule(UniverseId)
	local UseLocalizationResult = UseLocalizationFunction({ pageTitle = "CommonUI.Features.Label.Badges" })
	local UseContextResult = if FFlagSplitPaneBadgesSeeAllSupportRegion then ReactModule.useContext(PaneHostContext) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), SduiLoadTimer (upval)
		return (if p1.pageTimer then p1.pageTimer else p1.navigation and p1.navigation.getParam("pageTimer")) or SduiLoadTimer.createLoadTimer("BadgesSeeAll")
	end, { BadgesSeeAllPageKeyModule })
	ReactModule.useEffect(function()
		-- upvalues: UniverseId (copy), FetchBadgesSeeAllPageIfNeededModule (upval), UseMemoResult (copy)
		if UniverseId then
			FetchBadgesSeeAllPageIfNeededModule(UniverseId, UseMemoResult)
		end
	end, { UniverseId, UseMemoResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UniverseId (copy), SduiLoadTimer (upval), FetchBadgesSeeAllPageIfNeededModule (upval)
		if UniverseId then
			local BadgesSeeAll = SduiLoadTimer.createLoadTimer("BadgesSeeAll")
			BadgesSeeAll.start("refresh")
			FetchBadgesSeeAllPageIfNeededModule(UniverseId, BadgesSeeAll, true)
		end
	end, { UniverseId })
	
	if UniverseId == nil then
		return nil
	else
		return ReactModule.createElement(SduiPageEntryPoint, {
			appPage = "BadgesSeeAll",
			includeNavigationHeaderBar = true,
			configKey = BadgesSeeAllPageKeyModule,
			pageTimer = UseMemoResult,
			navButtonType = if FFlagSplitPaneBadgesSeeAllSupportRegion and UseContextResult ~= nil and UseContextResult.isHostCloseVisible then "none" else nil,
			pageTitle = UseLocalizationResult.pageTitle,
			refresh = UseResult,
			contentTag = CompositionTags.ContentRegion.Body
		})
	end
end)