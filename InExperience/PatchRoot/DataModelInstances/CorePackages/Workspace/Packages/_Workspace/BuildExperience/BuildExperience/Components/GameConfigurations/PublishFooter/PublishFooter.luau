local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local GameDetailModule = require(Parent.GameDetail)
local NavigationModule = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local SignalsReactModule = require(Parent.SignalsReact)
local UseOpenWebViewFunction = require(Parent.WebViewUtils).useOpenWebView
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local ExperienceGuidelinesModule = require(Parent.DataHydration.ExperienceGuidelines)
local PlaceVersionHistoryModule = require(Parent.DataHydration.PlaceVersionHistory)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local UniverseActivationModule = require(Parent.DataHydration.UniverseActivation)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FIntBuildPostPublishSnackbarAutoDismissSecondsModule = require(BuildExperience.Flags.FIntBuildPostPublishSnackbarAutoDismissSeconds)
local FriendsOnlyShareDialogModule = require(BuildExperience.Components.ShareAudience.FriendsOnlyShareDialog)
local ContentMaturityUtilsModule = require(BuildExperience.utils.ContentMaturityUtils)
local GameConfigurationActionsModule = require(BuildExperience.utils.GameConfigurationActions)
local GameConfigurationLabelsModule = require(BuildExperience.utils.GameConfigurationLabels)
local GetGameDetailsNavigationModule = require(BuildExperience.utils.getGameDetailsNavigation)
local RefreshPublishEligibilityModule = require(BuildExperience.utils.refreshPublishEligibility)
local UseClosableFocusRootModule = require(BuildExperience.utils.useClosableFocusRoot)
local GetVersionInformationStoreModule = require(BuildExperience.Stores.GetVersionInformationStore)
local UseGamePermissionsModule = require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local Button = FoundationModule.Button
local Popover = FoundationModule.Popover
local SnackbarDEPRECATED = FoundationModule.Snackbar_DEPRECATED
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide
local PrivacyType = UniverseConfigurationModule.PrivacyType
local FFlagEnableShareSheet = require(Parent.SharedFlags).FFlagEnableShareSheet
local FFlagBuildPublishNavigationSheetModule = require(BuildExperience.Flags.FFlagBuildPublishNavigationSheet)
local FFlagBuildPublishSheetDismissOnPublishModule = require(BuildExperience.Flags.FFlagBuildPublishSheetDismissOnPublish)
local FFlagBuildAdUpsellModule = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceActionOutcomeTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local FFlagBuildExperiencePublishSuccessAudienceSetModule = require(BuildExperience.Flags.FFlagBuildExperiencePublishSuccessAudienceSet)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local BuildContentRatingModule = if FFlagBuildExperienceSuggestedContentRatingModule then require(Parent.DataHydration.BuildContentRating) else nil
local UseSuggestedContentRatingToastModule = if FFlagBuildExperienceSuggestedContentRatingModule then require(BuildExperience.Components.SuggestedContentRatingCard.useSuggestedContentRatingToast) else nil
local GetAdUpsellEventStoreModule = if FFlagBuildAdUpsellModule then require(BuildExperience.Stores.GetAdUpsellEventStore) else nil
local UseStoreFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local GetRootNavigationFunction = NavigationModule.getRootNavigation
local UseNavigationFunction = NavigationModule.useNavigation
local OpenGameDetailsFunction = GameDetailModule.OpenGameDetails
local Debug = CreatorAgentChatModule.debug
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local ConfigurationActionTelemetryModule = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local SharePublishedExperienceModule = require(BuildExperience.utils.sharePublishedExperience)
local SharePublishedExperienceFunction = SharePublishedExperienceModule.sharePublishedExperience
local UseSharePublishedExperienceFunction = SharePublishedExperienceModule.useSharePublishedExperience
local Action = ConfigurationActionTelemetryModule.Action
local Context = ConfigurationActionTelemetryModule.Context
local FailureReason = ConfigurationActionTelemetryModule.FailureReason
local Stage = ConfigurationActionTelemetryModule.Stage
local t = {}

local function _(p1): boolean
	return typeof(p1) == "table" and (p1.status == "success" and typeof(p1.version) == "string" and p1.version ~= "")
end

local function buildPublicAudiences(Audiences)
	-- upvalues: UniverseActivationModule (copy)
	local List = {}
	local Audiences1 = Audiences or {}
	for _, value in Audiences1 do
		if value ~= UniverseActivationModule.Audience.Public and value ~= UniverseActivationModule.Audience.Friends then
			table.insert(List, value)
		end
	end
	table.insert(List, UniverseActivationModule.Audience.Public)
	
	return List
end

local function getPublishFailure(p1, Stage1)
	-- upvalues: GameConfigurationActionsModule (copy), FailureReason (copy), Stage (copy)
	local v1 = if type(p1) == "table" then p1 else nil
	
	if v1 == nil or v1.stage ~= GameConfigurationActionsModule.PublishFailureStage.SetAudience then
		return {
			reason = if v1 == nil or v1.responseCode ~= 16 then FailureReason.RequestFailed else FailureReason.AccountTooNew,
			stage = Stage1,
			error = p1
		}
	else
		local config = {
			reason = if IsNotVersionMatch then FailureReason.AudienceNotPublic else FailureReason.RequestFailed,
			stage = Stage.SetAudience,
			error = if v1.cause == nil then p1 else v1.cause
		}
		local PublishResult = v1.publishResult
		local IsNotVersionMatch: boolean = typeof(PublishResult) == "table" and (PublishResult.status == "success" and typeof(PublishResult.version) == "string") and PublishResult.version ~= ""
		
		return config
	end
end

local function PreviewButton(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), UseStoreFunction (copy), UseNavigationFunction (copy), ReactModule (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (copy), Context (copy), SendBuildExperienceEventModule (copy), GetRootNavigationFunction (copy), OpenGameDetailsFunction (copy), GetGameDetailsNavigationModule (copy), Button (copy), InputSize (copy), ButtonVariant (copy), FillBehavior (copy)
	local Preview = UseLocalizationFunction({
		preview = LocalizationStringsModule.GAME_CONFIGURATION_PREVIEW
	}).preview
	local UseStoreResult = UseStoreFunction()
	local UseNavigationResult = UseNavigationFunction()
	local OnPreviewFunction = p1.onPreview
	
	return ReactModule.createElement(Button, {
		LayoutOrder = 2,
		text = Preview,
		size = InputSize.Medium,
		variant = ButtonVariant.Standard,
		fillBehavior = FillBehavior.Fill,
		onActivated = ReactModule.useCallback(function()
			-- upvalues: FFlagBuildExperienceActionOutcomeTelemetryModule (upval), Context (upval), SendBuildExperienceEventModule (upval), p1 (copy), GetRootNavigationFunction (upval), UseNavigationResult (copy), OpenGameDetailsFunction (upval), GetGameDetailsNavigationModule (upval), UseStoreResult (copy), OnPreviewFunction (copy)
			if FFlagBuildExperienceActionOutcomeTelemetryModule then
				SendBuildExperienceEventModule("PREVIEW_CLICK", p1.telemetryIds, { context = Context.PublishFooter })
			end
			OpenGameDetailsFunction(tostring(p1.target.universeId), GetGameDetailsNavigationModule((GetRootNavigationFunction(UseNavigationResult))), { source = "BuildExperiencePublish" })(UseStoreResult)
			
			if OnPreviewFunction then
				OnPreviewFunction()
			end
		end, {
			UseNavigationResult,
			p1.target.universeId,
			UseStoreResult,
			OnPreviewFunction,
			p1.telemetryIds
		}),
		width = UDim.new(1, 0),
		testId = `{p1.actionsTestId}-preview`
	})
end

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), UseSharePublishedExperienceFunction (copy), SignalsReactModule (copy), PlaceVersionHistoryModule (copy), UniverseConfigurationModule (copy), ReactModule (copy), GameConfigurationLabelsModule (copy), UniverseActivationModule (copy), ContentMaturityUtilsModule (copy), UseOpenWebViewFunction (copy), FFlagBuildCheckGamePermissionsModule (copy), UseGamePermissionsModule (copy), UseSuggestedContentRatingToastModule (copy), BuildContentRatingModule (copy), PrivacyType (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (copy), FIntBuildPostPublishSnackbarAutoDismissSecondsModule (copy), FFlagEnableShareSheet (copy), SharePublishedExperienceFunction (copy), ConfigurationActionTelemetryModule (copy), Action (copy), Context (copy), GameConfigurationActionsModule (copy), RefreshPublishEligibilityModule (copy), FFlagBuildPublishSheetDismissOnPublishModule (copy), GetVersionInformationStoreModule (copy), SendBuildExperienceEventModule (copy), Stage (copy), GetAdUpsellEventStoreModule (copy), FFlagBuildAdUpsellModule (copy), buildPublicAudiences (copy), ExperienceGuidelinesModule (copy), t (copy), Debug (copy), FailureReason (copy), FFlagBuildExperiencePublishSuccessAudienceSetModule (copy), getPublishFailure (copy), FoundationModule (copy), UseClosableFocusRootModule (copy), FocusNavigationUtilsModule (copy), ResponsiveModule (copy), SnackbarDEPRECATED (copy), View (copy), FFlagBuildPublishNavigationSheetModule (copy), Popover (copy), PopoverAlign (copy), PopoverSide (copy), Button (copy), InputSize (copy), ButtonVariant (copy), FillBehavior (copy), PreviewButton (copy), FriendsOnlyShareDialogModule (copy)
	local UseLocalizationResult = UseLocalizationFunction({
		accountTooNewError = LocalizationStringsModule.GAME_CONFIGURATION_PUBLISH_ACCOUNT_TOO_NEW_ERROR,
		creatorHub = LocalizationStringsModule.GAME_CONFIGURATION_CREATOR_HUB,
		linkCopied = LocalizationStringsModule.GAME_CONFIGURATION_LINK_COPIED,
		publish = LocalizationStringsModule.GAME_CONFIGURATION_PUBLISH,
		publishAudienceError = LocalizationStringsModule.GAME_CONFIGURATION_PUBLISH_AUDIENCE_ERROR,
		publishError = LocalizationStringsModule.GAME_CONFIGURATION_PUBLISH_ERROR,
		publishSuccess = LocalizationStringsModule.GAME_CONFIGURATION_PUBLISH_SUCCESS,
		share = LocalizationStringsModule.GAME_CONFIGURATION_SHARE,
		updateRating = LocalizationStringsModule.GAME_CONFIGURATION_UPDATE_RATING,
		suggestedRatingComing = if FFlagBuildExperienceSuggestedContentRatingModule then LocalizationStringsModule.PUBLISH_SUGGESTED_RATING_COMING else nil
	})
	local AccountTooNewError = UseLocalizationResult.accountTooNewError
	local CreatorHub = UseLocalizationResult.creatorHub
	local LinkCopied = UseLocalizationResult.linkCopied
	local Publish = UseLocalizationResult.publish
	local PublishAudienceError = UseLocalizationResult.publishAudienceError
	local PublishError = UseLocalizationResult.publishError
	local PublishSuccess = UseLocalizationResult.publishSuccess
	local SuggestedRatingComing = UseLocalizationResult.suggestedRatingComing
	local Share = UseLocalizationResult.share
	local UpdateRating = UseLocalizationResult.updateRating
	local UseSharePublishedExperienceResult = UseSharePublishedExperienceFunction(p1.target.universeId)
	local UseSignalStateResult = SignalsReactModule.useSignalState(PlaceVersionHistoryModule.getPlaceVersionHistoryStore)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UniverseConfigurationModule.getUniverseConfigurationStore)
	local UseSignalStateResult2 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult1 (copy), p1 (copy)
		return UseSignalStateResult1.getAndFetchSummary(p1.target.universeId).data
	end, { UseSignalStateResult1, p1.target.universeId })))
	local Audience = GameConfigurationLabelsModule.getAudience((SignalsReactModule.useSignalState(UseSignalStateResult1.getAndFetchConfiguration(p1.target.universeId).data)))
	local UseSignalStateResult4 = nil
	local UseSignalStateResult3 = SignalsReactModule.useSignalState(UniverseActivationModule.getUniverseActivationStore)
	UseSignalStateResult4 = UseSignalStateResult3
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ContentMaturityUtilsModule (upval), p1 (copy)
		return ContentMaturityUtilsModule.isSealBroken(p1.target.universeId) and ContentMaturityUtilsModule.isContentUnrated(p1.target.universeId)
	end, {
		SignalsReactModule.useSignalState(ReactModule.useMemo(function()
			-- upvalues: UseSignalStateResult3 (copy), p1 (copy)
			return UseSignalStateResult3.getAndFetchEligibility(p1.target.universeId)
		end, { UseSignalStateResult3, p1.target.universeId }).data),
		p1.target.universeId
	})
	local UseOpenWebViewResult = UseOpenWebViewFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState("")
	local UseGamePermissionsModuleResult = if FFlagBuildCheckGamePermissionsModule then UseGamePermissionsModule({
		universeId = p1.target.universeId,
		isNewGame = p1.target.isNewGameTarget
	}) else nil
	local IsUseSignalStateResultEntry = false
	
	if FFlagBuildExperienceSuggestedContentRatingModule then
		UseSuggestedContentRatingToastModule(p1.target.universeId, UseStateResult2_1)
		IsUseSignalStateResultEntry = SignalsReactModule.useSignalState(BuildContentRatingModule.getBuildContentRatingStore(false).getIsForbidden)[p1.target.universeId] == true
	end
	local NoIsUseSignalStateResultEntry: boolean = FFlagBuildExperienceSuggestedContentRatingModule and (if FFlagBuildCheckGamePermissionsModule then UseGamePermissionsModuleResult.canEdit and not IsUseSignalStateResultEntry else not IsUseSignalStateResultEntry)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local IsNotAudienceMatch: boolean = if UseStateResult1 == PublishSuccess then p1.target.placeId ~= nil and (Audience ~= nil and Audience ~= PrivacyType.Private) else FFlagBuildExperienceSuggestedContentRatingModule and (SuggestedRatingComing ~= nil and (UseStateResult1 == SuggestedRatingComing and (p1.target.placeId ~= nil and (Audience ~= nil and Audience ~= PrivacyType.Private))))
	local UseMemoResult1 = if FFlagBuildExperienceActionOutcomeTelemetryModule then ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		return {
			universeId = p1.target.universeId,
			placeId = p1.target.placeId,
			conversationId = p1.target.sessionId
		}
	end, {
		p1.target.universeId,
		p1.target.placeId,
		p1.target.sessionId
	}) else nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), UseStateResult2_2 (copy)
		UseStateResult2_1("")
		UseStateResult2_2(nil)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult1 (copy), FIntBuildPostPublishSnackbarAutoDismissSecondsModule (upval), UseStateResult2_1 (copy)
		if UseStateResult1 == "" then
			return nil
		else
			local DelayedThread = task.delay(FIntBuildPostPublishSnackbarAutoDismissSecondsModule, UseStateResult2_1, "")
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		end
	end, { UseStateResult1 })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseStateResult2_2 (copy), FFlagEnableShareSheet (upval), UseSharePublishedExperienceResult (copy), SharePublishedExperienceFunction (upval), LinkCopied (copy), UseStateResult2_1 (copy)
		if p1.target.placeId == nil then return end
		UseStateResult2_2(nil)
		
		if FFlagEnableShareSheet then
			UseSharePublishedExperienceResult(p1.target.placeId)
			
			return
		end
		local SharePublishedExperienceResult = SharePublishedExperienceFunction(p1.target.placeId)
		
		if SharePublishedExperienceResult ~= nil and SharePublishedExperienceResult.copiedToClipboard and LinkCopied ~= nil then
			UseStateResult2_1(LinkCopied)
		end
	end, {
		LinkCopied,
		p1.target.placeId,
		UseSharePublishedExperienceResult
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildExperienceActionOutcomeTelemetryModule (upval), ConfigurationActionTelemetryModule (upval), Action (upval), UseMemoResult1 (copy), Context (upval), Audience (copy), UseStateResult2_1 (copy), PrivacyType (upval), UseStateResult2_2 (copy), UseResult1 (copy)
		if FFlagBuildExperienceActionOutcomeTelemetryModule then
			ConfigurationActionTelemetryModule.sendClick(Action.Share, UseMemoResult1, Context.PublishSnackbar, { audience = tostring(Audience) })
		end
		UseStateResult2_1("")
		
		if Audience == PrivacyType.FriendsOnly then
			UseStateResult2_2("friends")
			
			return
		end
		if Audience == PrivacyType.Public then
			UseResult1()
		end
	end, { Audience, UseResult1, UseMemoResult1 })
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_2 (copy)
		UseStateResult2_2(nil)
	end, {})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildExperienceActionOutcomeTelemetryModule (upval), ConfigurationActionTelemetryModule (upval), Action (upval), UseMemoResult1 (copy), Context (upval), UseOpenWebViewResult (copy), GameConfigurationActionsModule (upval), p1 (copy), CreatorHub (copy), RefreshPublishEligibilityModule (upval)
		if FFlagBuildExperienceActionOutcomeTelemetryModule then
			ConfigurationActionTelemetryModule.sendClick(Action.UpdateRating, UseMemoResult1, Context.PublishFooter)
		end
		UseOpenWebViewResult(GameConfigurationActionsModule.getExperienceQuestionnaireUrl(p1.target.universeId), CreatorHub, function()
			-- upvalues: RefreshPublishEligibilityModule (upval), p1 (upval)
			RefreshPublishEligibilityModule(p1.target.universeId)
		end)
	end, {
		CreatorHub,
		UseOpenWebViewResult,
		p1.target.universeId,
		UseMemoResult1
	})
	local OnPublished = if FFlagBuildPublishSheetDismissOnPublishModule then p1.onPublished else nil
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult (copy), p1 (copy), GetVersionInformationStoreModule (upval), SendBuildExperienceEventModule (upval), Context (upval), UseStateResult2 (copy), UseResult (copy), Stage (upval), GetAdUpsellEventStoreModule (upval), UseSignalStateResult2 (copy), FFlagBuildAdUpsellModule (upval), GameConfigurationActionsModule (upval), buildPublicAudiences (upval), UseSignalStateResult4 (ref), ContentMaturityUtilsModule (upval), ExperienceGuidelinesModule (upval), t (upval), Debug (upval), UseSignalStateResult1 (copy), UseSignalStateResult (copy), FFlagBuildExperienceActionOutcomeTelemetryModule (upval), ConfigurationActionTelemetryModule (upval), Action (upval), UseMemoResult1 (copy), FailureReason (upval), FFlagBuildExperienceSuggestedContentRatingModule (upval), NoIsUseSignalStateResultEntry (copy), FFlagBuildExperiencePublishSuccessAudienceSetModule (upval), BuildContentRatingModule (upval), FFlagBuildPublishSheetDismissOnPublishModule (upval), OnPublished (copy), UseStateResult2_1 (copy), SuggestedRatingComing (copy), PublishSuccess (copy), PublishAudienceError (copy), PublishError (copy), AccountTooNewError (copy), getPublishFailure (upval)
		if UseStateResult then return end
		local PlaceId = p1.target.placeId
		
		if PlaceId == nil then return end
		local Title = nil
		local Description = nil
		
		local function selectVersionNotes(Result)
			-- upvalues: GetVersionInformationStoreModule (upval), PlaceId (copy), Title (ref), Description (ref)
			local Draft = GetVersionInformationStoreModule().getDraft()
			local PlaceVersion = if Result == nil then nil else Result.placeVersions[1]
			
			if Draft ~= nil and Draft.placeId == PlaceId then
				Title = if Draft.title == "" then nil else Draft.title
				Description = if Draft.description == "" then nil else Draft.description
				
				return
			end
			if PlaceVersion ~= nil then
				Title = PlaceVersion.title
				Description = PlaceVersion.description
			end
		end
		
		SendBuildExperienceEventModule("PUBLISH_CLICK", {
			universeId = p1.target.universeId,
			placeId = PlaceId,
			conversationId = p1.target.sessionId
		}, { context = Context.PublishFooter })
		UseStateResult2(true)
		UseResult()
		local SaveAndPublish = Stage.SaveAndPublish
		local Flag = false
		
		local function _(p2)
			-- upvalues: GetAdUpsellEventStoreModule (upval), p1 (upval), Flag (ref)
			if typeof(p2) == "table" and p2.status == "success" and typeof(p2.version) == "string" and p2.version ~= "" then
				GetAdUpsellEventStoreModule(false).reportMenuPublish(p1.target.universeId, p1.target.sessionId, p2.version, Flag)
				
				return
			end
		end
		
		local function publish(p2)
			-- upvalues: SaveAndPublish (ref), Stage (upval), UseSignalStateResult2 (upval), FFlagBuildAdUpsellModule (upval), Flag (ref), GameConfigurationActionsModule (upval), p1 (upval), PlaceId (copy), Title (ref), Description (ref), buildPublicAudiences (upval)
			SaveAndPublish = Stage.SaveAndPublish
			local P8 = p2 or UseSignalStateResult2
			
			if FFlagBuildAdUpsellModule then
				Flag = true
			end
			return GameConfigurationActionsModule.publishExperience({
				universeId = p1.target.universeId,
				placeId = PlaceId,
				title = Title,
				description = Description,
				isActive = P8 ~= nil and P8.isActive == true,
				audiences = buildPublicAudiences(if P8 then P8.audiences else nil)
			})
		end
		
		local function startPublish()
			-- upvalues: UseSignalStateResult4 (upval), publish (copy), SaveAndPublish (ref), Stage (upval), p1 (upval), ContentMaturityUtilsModule (upval), ExperienceGuidelinesModule (upval), t (upval), Debug (upval), UseSignalStateResult1 (upval)
			if UseSignalStateResult4 == nil then
				return publish()
			else
				SaveAndPublish = Stage.RefreshEligibility
				
				return UseSignalStateResult4.refreshEligibility(p1.target.universeId):andThen(function()
					-- upvalues: ContentMaturityUtilsModule (upval), p1 (upval), ExperienceGuidelinesModule (upval), t (upval), Debug (upval), SaveAndPublish (upval), Stage (upval), UseSignalStateResult1 (upval), publish (upval)
					if ContentMaturityUtilsModule.isSealBroken(p1.target.universeId) and ContentMaturityUtilsModule.isContentUnrated(p1.target.universeId) then
						return ExperienceGuidelinesModule.getExperienceGuidelinesStore().refreshDetailedGuidelines(p1.target.universeId):andThen(function()
							-- upvalues: t (upval)
							return t
						end, function(p2)
							-- upvalues: Debug (upval), p1 (upval), t (upval)
							Debug.log("warn", "build_experience content maturity refresh failed", {
								errorMessage = tostring(p2),
								universeId = p1.target.universeId
							})
							
							return t
						end)
					else
						SaveAndPublish = Stage.RefreshSummary
						
						return UseSignalStateResult1.refreshSummary(p1.target.universeId):andThen(function(Result)
							-- upvalues: publish (upval)
							return publish(Result)
						end)
					end
				end)
			end
		end
		
		local Draft = GetVersionInformationStoreModule().getDraft()
		local Promise = nil
		
		if Draft == nil or Draft.placeId ~= PlaceId then
			Promise = UseSignalStateResult.fetchPageHistory(PlaceId):andThen(selectVersionNotes, function()
				-- upvalues: GetVersionInformationStoreModule (upval), PlaceId (copy), Title (ref), Description (ref)
				local Draft = GetVersionInformationStoreModule().getDraft()
				
				if Draft ~= nil and Draft.placeId == PlaceId then
					Title = if Draft.title == "" then nil else Draft.title
					Description = if Draft.description == "" then nil else Draft.description
					
					return
				end
			end):andThen(startPublish)
		else
			local Draft1 = GetVersionInformationStoreModule().getDraft()
			
			if Draft1 ~= nil and Draft1.placeId == PlaceId then
				Title = if Draft1.title == "" then nil else Draft1.title
				Description = if Draft1.description == "" then nil else Draft1.description
			end
			if UseSignalStateResult4 == nil then
				Promise = publish()
			else
				SaveAndPublish = Stage.RefreshEligibility
				Promise = UseSignalStateResult4.refreshEligibility(p1.target.universeId):andThen(function()
					-- upvalues: ContentMaturityUtilsModule (upval), p1 (upval), ExperienceGuidelinesModule (upval), t (upval), Debug (upval), SaveAndPublish (ref), Stage (upval), UseSignalStateResult1 (upval), publish (copy)
					if ContentMaturityUtilsModule.isSealBroken(p1.target.universeId) and ContentMaturityUtilsModule.isContentUnrated(p1.target.universeId) then
						return ExperienceGuidelinesModule.getExperienceGuidelinesStore().refreshDetailedGuidelines(p1.target.universeId):andThen(function()
							-- upvalues: t (upval)
							return t
						end, function(p2)
							-- upvalues: Debug (upval), p1 (upval), t (upval)
							Debug.log("warn", "build_experience content maturity refresh failed", {
								errorMessage = tostring(p2),
								universeId = p1.target.universeId
							})
							
							return t
						end)
					else
						SaveAndPublish = Stage.RefreshSummary
						
						return UseSignalStateResult1.refreshSummary(p1.target.universeId):andThen(function(Result)
							-- upvalues: publish (upval)
							return publish(Result)
						end)
					end
				end)
			end
		end
		Promise:andThen(function(Result)
			-- upvalues: t (upval), FFlagBuildExperienceActionOutcomeTelemetryModule (upval), ConfigurationActionTelemetryModule (upval), Action (upval), UseMemoResult1 (upval), FailureReason (upval), SaveAndPublish (ref), FFlagBuildExperienceSuggestedContentRatingModule (upval), NoIsUseSignalStateResultEntry (upval), FFlagBuildExperiencePublishSuccessAudienceSetModule (upval), FFlagBuildAdUpsellModule (upval), GetAdUpsellEventStoreModule (upval), p1 (upval), Flag (ref), GetVersionInformationStoreModule (upval), PlaceId (copy), UseSignalStateResult (upval), BuildContentRatingModule (upval), FFlagBuildPublishSheetDismissOnPublishModule (upval), OnPublished (upval), UseStateResult2_1 (upval), SuggestedRatingComing (upval), PublishSuccess (upval)
			if Result ~= t then
				if typeof(Result) ~= "table" or Result.status ~= "success" or typeof(Result.version) ~= "string" or Result.version == "" then
					error({
						errorMessage = "save_and_publish expected status=success and a non-empty version; " .. `got status={tostring(Result.status)}, version={tostring(Result.version)}`
					})
				end
				local IsContentRatingRequested: boolean = FFlagBuildExperienceSuggestedContentRatingModule and (NoIsUseSignalStateResultEntry and Result.contentRatingRequested == true)
				
				if FFlagBuildExperienceActionOutcomeTelemetryModule then
					ConfigurationActionTelemetryModule.sendSuccess(Action.Publish, UseMemoResult1, nil, {
						version = tostring(Result.version),
						audienceSet = if FFlagBuildExperiencePublishSuccessAudienceSetModule then "true" else nil,
						ratingComing = tostring(IsContentRatingRequested),
						ratingRequested = tostring(Result.contentRatingRequested == true)
					})
				end
				if FFlagBuildAdUpsellModule and (typeof(Result) == "table" and Result.status == "success" and typeof(Result.version) == "string" and Result.version ~= "") then
					GetAdUpsellEventStoreModule(false).reportMenuPublish(p1.target.universeId, p1.target.sessionId, Result.version, Flag)
				end
				GetVersionInformationStoreModule().clearDraft(PlaceId)
				UseSignalStateResult.fetchHistory(PlaceId)
				UseSignalStateResult.fetchLiveVersion(PlaceId)
				
				if IsContentRatingRequested then
					BuildContentRatingModule.getBuildContentRatingStore(false).expectRating(p1.target.universeId)
				end
				if not FFlagBuildPublishSheetDismissOnPublishModule then
					UseStateResult2_1(if IsContentRatingRequested and SuggestedRatingComing ~= nil then SuggestedRatingComing else PublishSuccess)
				elseif OnPublished ~= nil then
					OnPublished(if IsContentRatingRequested then "ratingComing" else "published")
					
					return
				end
				return
			elseif FFlagBuildExperienceActionOutcomeTelemetryModule then
				ConfigurationActionTelemetryModule.sendFailure(Action.Publish, UseMemoResult1, {
					error = nil,
					reason = FailureReason.RatingRequired,
					stage = SaveAndPublish
				})
			end
		end):catch(function(Err)
			-- upvalues: GameConfigurationActionsModule (upval), PublishAudienceError (upval), PublishError (upval), AccountTooNewError (upval), FFlagBuildExperienceSuggestedContentRatingModule (upval), NoIsUseSignalStateResultEntry (upval), GetVersionInformationStoreModule (upval), PlaceId (copy), UseSignalStateResult (upval), BuildContentRatingModule (upval), p1 (upval), getPublishFailure (upval), SaveAndPublish (ref), Debug (upval), FFlagBuildExperienceActionOutcomeTelemetryModule (upval), FFlagBuildExperiencePublishSuccessAudienceSetModule (upval), ConfigurationActionTelemetryModule (upval), Action (upval), UseMemoResult1 (upval), UseStateResult2_1 (upval)
			local IsTable = typeof(Err) == "table"
			local IsStageMatch: boolean = IsTable and Err.stage == GameConfigurationActionsModule.PublishFailureStage.SetAudience
			
			if IsStageMatch then
				local PublishResult = Err.publishResult
				IsStageMatch = typeof(PublishResult) == "table" and (PublishResult.status == "success" and typeof(PublishResult.version) == "string") and PublishResult.version ~= ""
			end
			local IsResponseCodeMatch: boolean = IsTable and Err.responseCode == 16
			local AccountTooNewError1 = if IsResponseCodeMatch then AccountTooNewError elseif IsStageMatch then PublishAudienceError else PublishError
			local IsContentRatingRequested: boolean = IsStageMatch and (FFlagBuildExperienceSuggestedContentRatingModule and (NoIsUseSignalStateResultEntry and Err.publishResult.contentRatingRequested == true))
			
			if IsStageMatch then
				GetVersionInformationStoreModule().clearDraft(PlaceId)
				UseSignalStateResult.fetchHistory(PlaceId)
				UseSignalStateResult.fetchLiveVersion(PlaceId)
				
				if IsContentRatingRequested then
					BuildContentRatingModule.getBuildContentRatingStore(false).expectRating(p1.target.universeId)
				end
			end
			local PublishFailure = getPublishFailure(Err, SaveAndPublish)
			Debug.log("warn", "build_experience publish failed", {
				errorMessage = if IsTable and Err.errorMessage ~= nil then tostring(Err.errorMessage) else tostring(Err),
				placeId = PlaceId,
				responseCode = if IsTable then Err.responseCode else nil,
				stage = PublishFailure.stage,
				universeId = p1.target.universeId
			})
			
			if FFlagBuildExperienceActionOutcomeTelemetryModule then
				if FFlagBuildExperiencePublishSuccessAudienceSetModule and IsStageMatch then
					ConfigurationActionTelemetryModule.sendSuccess(Action.Publish, UseMemoResult1, nil, {
						audienceSet = "false",
						version = tostring(Err.publishResult.version),
						ratingComing = tostring(IsContentRatingRequested),
						ratingRequested = tostring(Err.publishResult.contentRatingRequested == true)
					})
				end
				ConfigurationActionTelemetryModule.sendFailure(Action.Publish, UseMemoResult1, PublishFailure, nil, if IsStageMatch then {
					ratingComing = tostring(IsContentRatingRequested),
					ratingRequested = tostring(Err.publishResult.contentRatingRequested == true)
				} else nil)
			end
			UseStateResult2_1(AccountTooNewError1)
		end):finally(function()
			-- upvalues: UseStateResult2 (upval)
			UseStateResult2(false)
		end)
	end, {
		if FFlagBuildAdUpsellModule then Audience else nil, UseResult, UseStateResult,
		UseSignalStateResult, p1.target.placeId, p1.target.sessionId,
		p1.target.universeId, UseSignalStateResult4, UseSignalStateResult1,
		UseSignalStateResult2, AccountTooNewError, PublishAudienceError, PublishError,
		PublishSuccess, UseMemoResult1, SuggestedRatingComing,
		NoIsUseSignalStateResultEntry, OnPublished
	})
	local ActionsName: string = `{p1.testId}.actions`
	local NoFFlagBuildCheckGamePermissionsModule = not FFlagBuildCheckGamePermissionsModule or UseGamePermissionsModuleResult.canPublish
	local UseRefResult = ReactModule.useRef(nil)
	local IsUsePreferredInputResultMatch = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Directional
	
	return ReactModule.createElement(View, {
		LayoutOrder = 3,
		tag = {
			["col gap-small size-full-0 auto-y"] = true,
			["bg-surface-0"] = not FFlagBuildPublishNavigationSheetModule
		}
	}, {
		PublishSnackbar = ReactModule.createElement(Popover.Root, {
			isOpen = UseStateResult1 ~= "",
			testId = `{p1.testId}.publish-snackbar-popover`
		}, {
			Anchor = ReactModule.createElement(Popover.Anchor, { anchorRef = UseRefResult }),
			Content = ReactModule.createElement(Popover.Content, {
				hasArrow = false,
				selectionGroup = false,
				align = PopoverAlign.Center,
				backgroundStyle = FoundationModule.Hooks.useTokens().Color.None,
				side = PopoverSide.Top
			}, {
				Snackbar = ReactModule.createElement(SnackbarDEPRECATED, {
					LayoutOrder = 1,
					ref = UseClosableFocusRootModule({
						surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PopUp,
						isOpen = UseStateResult1 ~= "",
						onClose = UseResult
					}),
					title = UseStateResult1,
					action = if IsNotAudienceMatch then { text = Share, onActivated = UseResult2 } else nil,
					onClose = if IsUsePreferredInputResultMatch then nil else UseResult,
					testId = `{p1.testId}.publish-snackbar`
				})
			})
		}),
		Actions = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "row gap-small size-full-0 auto-y padding-y-medium",
			ref = UseRefResult,
			testId = ActionsName
		}, {
			Publish = ReactModule.createElement(Button, {
				LayoutOrder = 1,
				text = if UseMemoResult then UpdateRating else Publish,
				size = InputSize.Medium,
				variant = ButtonVariant.Emphasis,
				fillBehavior = FillBehavior.Fill,
				isDisabled = p1.target.placeId == nil or not NoFFlagBuildCheckGamePermissionsModule,
				isLoading = UseStateResult,
				onActivated = if UseMemoResult then UseResult4 else UseResult5,
				width = UDim.new(1, 0),
				testId = `{ActionsName}-publish`
			}),
			Preview = if p1.showPreviewButton == false then nil else ReactModule.createElement(PreviewButton, {
				target = p1.target,
				actionsTestId = ActionsName,
				onPreview = p1.onPreview,
				telemetryIds = UseMemoResult1
			})
		}),
		FriendsOnlyShareDialog = if UseStateResult3 == "friends" and Audience == PrivacyType.FriendsOnly then ReactModule.createElement(FriendsOnlyShareDialogModule, { onCancel = UseResult3, onShare = UseResult1 }) else nil
	})
end