-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsReactModule = require(Parent.SignalsReact)
local UseOpenWebViewFunction = require(Parent.WebViewUtils).useOpenWebView
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local _ = require(script.Parent.PublishConfigurationContentView)
local ExperienceGuidelinesModule = require(Parent.DataHydration.ExperienceGuidelines)
local UniverseActivationModule = require(Parent.DataHydration.UniverseActivation)
local ContentMaturityUtilsModule = require(BuildExperience.utils.ContentMaturityUtils)
local GameConfigurationActionsModule = require(BuildExperience.utils.GameConfigurationActions)
local GameConfigurationLabelsModule = require(BuildExperience.utils.GameConfigurationLabels)
local RefreshPublishEligibilityModule = require(BuildExperience.utils.refreshPublishEligibility)
local UseGamePermissionsModule = require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceConfigurationRowTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceConfigurationRowTelemetry)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local SendConfigurationRowClickModule = require(BuildExperience.Telemetry.sendConfigurationRowClick)
local FFlagMyStatsMediaSelector = SharedFlagsModule.FFlagMyStatsMediaSelector

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), UseOpenWebViewFunction (copy), FFlagBuildCheckGamePermissionsModule (copy), UseGamePermissionsModule (copy), ExperienceGuidelinesModule (copy), ReactModule (copy), SignalsReactModule (copy), UniverseActivationModule (copy), ContentMaturityUtilsModule (copy), GameConfigurationLabelsModule (copy), GameConfigurationActionsModule (copy), RefreshPublishEligibilityModule (copy), FFlagBuildExperienceConfigurationRowTelemetryModule (copy), SendConfigurationRowClickModule (copy), FFlagMyStatsMediaSelector (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		creatorHub = LocalizationStringsModule.GAME_CONFIGURATION_CREATOR_HUB,
		loading = LocalizationStringsModule.GAME_CONFIGURATION_LOADING,
		questionnaireRequiredBanner = LocalizationStringsModule.GAME_CONFIGURATION_QUESTIONNAIRE_REQUIRED_BANNER
	})
	local CreatorHub = UseLocalizationResult.creatorHub
	local Loading = UseLocalizationResult.loading
	local QuestionnaireRequiredBanner = UseLocalizationResult.questionnaireRequiredBanner
	local UseOpenWebViewResult = UseOpenWebViewFunction()
	local UseGamePermissionsModuleResult = if FFlagBuildCheckGamePermissionsModule then UseGamePermissionsModule({ universeId = p1.universeId, isNewGame = p1.isNewGame }) else nil
	local ExperienceGuidelinesStore = ExperienceGuidelinesModule.getExperienceGuidelinesStore()
	local UseSignalStateResult = SignalsReactModule.useSignalState(ReactModule.useMemo(function()
		-- upvalues: ExperienceGuidelinesStore (copy), p1 (copy)
		return ExperienceGuidelinesStore.getAndFetchDetailedGuidelines(p1.universeId)
	end, { ExperienceGuidelinesStore, p1.universeId }).data)
	local BuildMaturityBannerText = nil
	local UniverseActivationStore = UniverseActivationModule.getUniverseActivationStore()
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(ReactModule.useMemo(function()
		-- upvalues: UniverseActivationStore (copy), p1 (copy)
		return UniverseActivationStore.getAndFetchEligibility(p1.universeId)
	end, { UniverseActivationStore, p1.universeId }).data)
	local IsContentUnrated = ContentMaturityUtilsModule.isContentUnrated(p1.universeId)
	local IsSealBroken = ContentMaturityUtilsModule.isSealBroken(p1.universeId)
	local ProvisionalRating = if UseSignalStateResult1 then UseSignalStateResult1.provisionalRating else nil
	local NoIsSealBroken: boolean = IsContentUnrated and not IsSealBroken
	
	if IsSealBroken and IsContentUnrated then
		BuildMaturityBannerText = QuestionnaireRequiredBanner
	end
	local ContentMaturityText = GameConfigurationLabelsModule.getContentMaturityText(UseSignalStateResult, ProvisionalRating, NoIsSealBroken) or Loading
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseOpenWebViewResult (copy), GameConfigurationActionsModule (upval), p1 (copy), CreatorHub (copy)
		UseOpenWebViewResult(GameConfigurationActionsModule.getCreatorHubConfigureUrl(p1.universeId), CreatorHub)
	end, { CreatorHub, UseOpenWebViewResult, p1.universeId })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseOpenWebViewResult (copy), GameConfigurationActionsModule (upval), p1 (copy), CreatorHub (copy), RefreshPublishEligibilityModule (upval)
		UseOpenWebViewResult(GameConfigurationActionsModule.getExperienceQuestionnaireUrl(p1.universeId), CreatorHub, function()
			-- upvalues: RefreshPublishEligibilityModule (upval), p1 (upval)
			RefreshPublishEligibilityModule(p1.universeId)
		end)
	end, { CreatorHub, UseOpenWebViewResult, p1.universeId })
	local UseResult2 = if FFlagBuildExperienceConfigurationRowTelemetryModule then ReactModule.useCallback(function(p2)
		-- upvalues: SendConfigurationRowClickModule (upval), p1 (copy)
		SendConfigurationRowClickModule("publish", {
			universeId = p1.universeId,
			placeId = p1.placeId,
			sessionId = p1.sessionId
		}, p2)
	end, { p1.universeId, p1.placeId, p1.sessionId }) else nil
	
	return {
		buildMaturityBannerText = BuildMaturityBannerText,
		contentMaturityText = ContentMaturityText,
		onOpenIconAndThumbnails = if FFlagMyStatsMediaSelector then p1.onOpenMediaSelectionPage else UseResult,
		onOpenTitleDescriptionPage = p1.onOpenTitleDescriptionPage,
		onOpenContentMaturity = UseResult1,
		onOpenVersionTitleDescriptionPage = p1.onOpenVersionTitleDescriptionPage,
		onOpenVersionHistory = p1.onOpenVersionHistory,
		onRowActivated = if FFlagBuildExperienceConfigurationRowTelemetryModule then UseResult2 else nil,
		isEditDisabled = FFlagBuildCheckGamePermissionsModule and not UseGamePermissionsModuleResult.canEdit,
		isIconAndThumbnailsDisabled = FFlagBuildCheckGamePermissionsModule and (not FFlagMyStatsMediaSelector and not UseGamePermissionsModuleResult.canViewOnCreatorHub),
		suggestedRatingUniverseId = if FFlagBuildExperienceSuggestedContentRatingModule and p1.universeId > 0 then p1.universeId else nil,
		layoutOrder = p1.layoutOrder,
		testId = p1.testId
	}
end