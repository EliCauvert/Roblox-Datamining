-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local _ = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local SduiPageEntryPoint = SduiSharedUtilitiesModule.SduiPageEntryPoint
local GetSduiClientPageScopeFunction = SduiSharedUtilitiesModule.getSduiClientPageScope
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FFlagSplitPaneDevStoreSeeAllSupportRegion = require(Parent.SharedFlags).FFlagSplitPaneDevStoreSeeAllSupportRegion
local PaneHostContext = if FFlagSplitPaneDevStoreSeeAllSupportRegion then require(Parent.SplitPane).PaneHostContext else nil
local FetchDevStoreSeeAllPageIfNeededModule = require(ExperienceStoreServerDrivenUi.Api.fetchDevStoreSeeAllPageIfNeeded)
local FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPointModule = require(ExperienceStoreServerDrivenUi.Flags.FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPoint)
local UseAppPolicy = if FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPointModule then require(Parent.UniversalAppPolicy).useAppPolicy else nil
local PersonalizedRecommendationsHeaderMenuModule = if FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPointModule then require(ExperienceStoreServerDrivenUi.Components.PersonalizedRecommendationsHeaderMenu) else nil
local GetDevStoreSeeAllPageKeyModule = require(ExperienceStoreServerDrivenUi.Utils.getDevStoreSeeAllPageKey)

local function getFromPropsOrNavigationParams(p1, p2) --[[ Line: 47 | Recovered 2 calls inlined by the compiler ]]
	return p1[p2] or p1.navigation and p1.navigation.getParam(p2)
end

return ReactModule.memo(function(p1)
	-- upvalues: GetDevStoreSeeAllPageKeyModule (copy), UseLocalizationFunction (copy), FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPointModule (copy), UseAppPolicy (copy), FFlagSplitPaneDevStoreSeeAllSupportRegion (copy), ReactModule (copy), PaneHostContext (copy), SduiLoadTimer (copy), FFlagSduiErrorPaths (copy), GetSduiClientPageScopeFunction (copy), FetchDevStoreSeeAllPageIfNeededModule (copy), SduiPageEntryPoint (copy), PersonalizedRecommendationsHeaderMenuModule (copy), CompositionTags (copy), getFromPropsOrNavigationParams (copy)
	local UniverseId = getFromPropsOrNavigationParams(p1, "universeId")
	local DevStoreSeeAllPageKeyModule = GetDevStoreSeeAllPageKeyModule(UniverseId)
	local UseLocalizationResult = UseLocalizationFunction({ pageTitle = "Feature.GameDetails.Label.Store" })
	local UseAppPolicyResult = if FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPointModule then UseAppPolicy(function(p2)
		return p2.getShowInContextPersonalizedRecommendationsExperienceDetailsStore()
	end) else false
	local UseContextResult = if FFlagSplitPaneDevStoreSeeAllSupportRegion then ReactModule.useContext(PaneHostContext) else nil
	local PageTimer = getFromPropsOrNavigationParams(p1, "pageTimer")
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: PageTimer (copy), SduiLoadTimer (upval)
		return PageTimer or SduiLoadTimer.createLoadTimer("DevStoreSeeAll")
	end, { DevStoreSeeAllPageKeyModule, PageTimer })
	
	if FFlagSduiErrorPaths then
		ReactModule.useMemo(function()
			-- upvalues: UniverseId (copy), GetSduiClientPageScopeFunction (upval), DevStoreSeeAllPageKeyModule (copy)
			if UniverseId then
				local SduiClientPageScope = GetSduiClientPageScopeFunction(DevStoreSeeAllPageKeyModule)
				SduiClientPageScope.set("devStoreSectionsFired", {})
				
				return SduiClientPageScope
			else
				return nil
			end
		end, { DevStoreSeeAllPageKeyModule, UseMemoResult, UniverseId })
	end
	ReactModule.useEffect(function()
		-- upvalues: UniverseId (copy), FetchDevStoreSeeAllPageIfNeededModule (upval), UseMemoResult (copy)
		if UniverseId then
			FetchDevStoreSeeAllPageIfNeededModule(UniverseId, UseMemoResult)
		end
	end, { UniverseId, UseMemoResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UniverseId (copy), SduiLoadTimer (upval), FetchDevStoreSeeAllPageIfNeededModule (upval)
		if UniverseId then
			local DevStoreSeeAll = SduiLoadTimer.createLoadTimer("DevStoreSeeAll")
			DevStoreSeeAll.start("refresh")
			FetchDevStoreSeeAllPageIfNeededModule(UniverseId, DevStoreSeeAll, true)
		end
	end, { UniverseId })
	
	if UniverseId == nil then
		return nil
	else
		return ReactModule.createElement(SduiPageEntryPoint, {
			appPage = "DevStoreSeeAll",
			includeNavigationHeaderBar = true,
			configKey = DevStoreSeeAllPageKeyModule,
			pageTimer = UseMemoResult,
			navButtonType = if FFlagSplitPaneDevStoreSeeAllSupportRegion and UseContextResult ~= nil and UseContextResult.isHostCloseVisible then "none" else nil,
			pageTitle = UseLocalizationResult.pageTitle,
			refresh = UseResult,
			renderUtilities = if FFlagDevStoreSeeAllPersonalizedRecommendationsEntryPointModule and UseAppPolicyResult then function()
				-- upvalues: ReactModule (upval), PersonalizedRecommendationsHeaderMenuModule (upval)
				return ReactModule.createElement(PersonalizedRecommendationsHeaderMenuModule)
			end else nil,
			contentTag = CompositionTags.ContentRegion.Body,
			layoutTag = CompositionTags.Layout.Detail
		})
	end
end)