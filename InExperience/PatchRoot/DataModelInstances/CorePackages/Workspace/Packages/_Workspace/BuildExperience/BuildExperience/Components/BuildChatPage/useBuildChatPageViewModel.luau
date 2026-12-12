local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceCompactEmptyStateModule = require(BuildExperience.Flags.FFlagBuildExperienceCompactEmptyState)
local FFlagBuildDisableNewGameComposerAutoFocusModule = require(BuildExperience.Flags.FFlagBuildDisableNewGameComposerAutoFocus)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local UseBuildModelSelectionModule = require(BuildExperience.Chat.useBuildModelSelection)
local GetBuildModelSelectionStoreModule = require(BuildExperience.Stores.GetBuildModelSelectionStore)
local GuiService = game:GetService("GuiService")
local MessageBusService = game:GetService("MessageBusService")
local UserInputService = game:GetService("UserInputService")
local _ = require(Parent.DataHydration.BuildGameCards)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(BuildExperience.Chat.chatTypes)
local UseChatPlaytestFooterModule = require(BuildExperience.Chat.useChatPlaytestFooter)
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceDeveloperProductContextModule = require(BuildExperience.Flags.FFlagBuildExperienceDeveloperProductContext)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildRequestPromptChipsOnEditModule = require(BuildExperience.Flags.FFlagBuildRequestPromptChipsOnEdit)
local FFlagSendTemplateContextWithPromptModule = require(BuildExperience.Flags.FFlagSendTemplateContextWithPrompt)
local FtuxChipSelectionModule = require(BuildExperience.Chat.ftuxChipSelection)
local FFlagBuildPublishSheetReturnOnBackModule = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local UseBuildPromptChipRequestsModule = require(BuildExperience.Chat.useBuildPromptChipRequests)
local FFlagBuildExperienceFTUXLandingCardModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXLandingCard)
local UseIsNewBuildUserModule = require(BuildExperience.utils.useIsNewBuildUser)
local UseBuildPromptDraftModule = require(BuildExperience.Chat.useBuildPromptDraft)
local UseChatSessionCoreModule = require(BuildExperience.Chat.useChatSessionCore)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local _ = require(BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters)
local FFlagBuildExperienceChatOpenIdModule = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local UseDictationTelemetryGranularityModule = require(BuildExperience.Components.Chat.useDictationTelemetryGranularity)
local GetBuildPromptChipsStoreModule = require(BuildExperience.Stores.GetBuildPromptChipsStore)
local GetBuildOverflowMenuStoreModule = require(BuildExperience.Stores.GetBuildOverflowMenuStore)
local GetCreatorAgentResumeStoreModule = require(BuildExperience.Stores.GetCreatorAgentResumeStore)
local PromptChipsStatusModule = require(BuildExperience.Stores.GetBuildPromptChipsStore.promptChipsStatus)
local _ = require(script.Parent.BuildChatPageView)
local FFlagBuildEnableFTUXChipsModule = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local FFlagBuildExperienceFTUXChipSendGuidanceModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildExperienceFTUXChipConversationIdTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipConversationIdTelemetry)
local FFlagBuildExperienceFTUXChipExhaustedTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScrollModule = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local FFlagBuildExperienceFTUXChipHintCopyModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipHintCopy)
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseCreatorCreditChatUpsellViewModelModule = require(script.Parent.useCreatorCreditChatUpsellViewModel)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceAnalytics = require(Parent.SharedFlags).FFlagBuildExperienceAnalytics
local FFlagBuildExperienceUnreadServiceModule = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local UseSuggestedContentRatingAttentionModule = if FFlagBuildExperienceSuggestedContentRatingModule then require(BuildExperience.Components.SuggestedContentRatingCard.useSuggestedContentRatingAttention) else nil
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local FFlagBuildAdUpsellModule = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceAdsAndRobuxTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildAgentAdCampaignCardModule = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local UseAgentAdCampaignChatViewModelModule = if FFlagBuildAgentAdCampaignCardModule then require(script.Parent.useAgentAdCampaignChatViewModel) else nil
local FFlagEnableBuildAdPromotionModule = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local GetAdUpsellEventStoreModule = if FFlagBuildAdUpsellModule then require(BuildExperience.Stores.GetAdUpsellEventStore) else nil
local GameConfigurationLabelsModule = if FFlagBuildAdUpsellModule or FFlagEnableBuildAdPromotionModule then require(BuildExperience.utils.GameConfigurationLabels) else nil
local UseAdUpsellChatViewModelModule = if FFlagBuildAdUpsellModule then require(script.Parent.useAdUpsellChatViewModel) else nil
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local UseGamePermissionsModule = require(BuildExperience.useGamePermissions)
local FFlagBuildExperiencePlaytestCardPublishCtaModule = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceManageDevProductModule = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagBuildInspirationTabModule = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local UseKeepComposerFocusOnSendModule = require(BuildExperience.PromptQueue.useKeepComposerFocusOnSend)
local UsePromptQueueModule = if FFlagBuildExperiencePromptQueueModule then require(BuildExperience.PromptQueue.usePromptQueue) else nil
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local FFlagBuildChatCardCarouselModule = require(BuildExperience.Flags.FFlagBuildChatCardCarousel)
local FFlagBuildChatCardCarouselTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatCardCarouselTelemetry)
local UseBuildChatCarouselCardsModule = require(BuildExperience.Components.BuildChatCarousel.useBuildChatCarouselCards)
local BuildAppStorageKeyEngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorageModule = if BuildAppStorageKeyEngineFeature then require(BuildExperience.Storage.BuildAppStorage) else nil
local Default = require(Parent.LinkingProtocol).LinkingProtocol.default
local PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol
local UseTokensFunction = FoundationModule.Hooks.useTokens
local RealtimeMessageId = MessageBusService:GetMessageId("Realtime", "appResume")
local config = { allComplete = false, groups = {} }
local list = {
	"1 of 4: What type of game do you want to create",
	"2 of 4: Pick a style",
	"3 of 4: Pick a location",
	"4 of 4: What do players do?",
	"Looks fun! Hit send"
}

local function neverGateSend(): boolean
	return false
end

local config1 = {
	adUpsellCongratsAnchorIndex = nil,
	adUpsellFreePromotionsRemaining = 0,
	isAdUpsellCreatePending = false,
	isAdCampaignSheetOpen = false,
	hasAdCampaignCreateError = false,
	adCampaignCreateErrorKind = nil,
	adCampaignAttemptedOption = nil,
	adCampaignDurationDays = nil,
	adCampaignEstimatedPriceRobux = nil,
	adCampaignOffers = nil,
	adCampaignRunStartTimeMs = nil,
	adCampaignRunEndTimeMs = nil,
	isAdCampaignCreatedToastVisible = false,
	adUpsellCards = {},
	onAdCampaignCreatedToastDismiss = function() end,
	onAdUpsellCreate = function() end,
	onAdUpsellDismiss = function() end,
	onAdUpsellImpression = function() end,
	onAdCampaignSheetClose = function() end,
	onAdCampaignSheetCreate = function() end
}
local config2 = {
	isSheetOpen = false,
	isCreatePending = false,
	hasCreateError = false,
	createErrorKind = nil,
	campaignOffers = nil,
	runStartTimeMs = nil,
	onOfferSelected = function() end,
	isCreateDisabled = function(): boolean
		return true
	end,
	getCardState = function()
		return nil
	end,
	onSheetClose = function() end,
	onSheetCreate = function() end
}

local function _(): number
	-- upvalues: UserInputService (copy), GuiService (copy)
	return if UserInputService.OnScreenKeyboardVisible then math.max(0, UserInputService.OnScreenKeyboardPosition.Y - GuiService:GetGuiInset().Y) else 0
end

local function useUniverseSummary(UniverseId)
	-- upvalues: UniverseConfigurationModule (copy), ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy)
	local UniverseConfigurationStore = UniverseConfigurationModule.getUniverseConfigurationStore()
	
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UniverseId (copy), UniverseConfigurationStore (copy)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: UniverseId (upval), UniverseConfigurationStore (upval)
			return if UniverseId == nil or UniverseId == 0 then nil else UniverseConfigurationStore.getAndFetchSummary(UniverseId).data(p1)
		end)
	end, { UniverseConfigurationStore, UniverseId })))
end

local _ = function(p1)
	-- upvalues: UniverseConfigurationModule (copy)
	local UniverseConfigurationStore = UniverseConfigurationModule.getUniverseConfigurationStore()
	
	if UniverseConfigurationStore.getSummary(p1).data(false) ~= nil then
		UniverseConfigurationStore.fetchSummary(p1)
	end
end

local function getResolvedSessionId(Messages, SessionId, UniverseId)
	if SessionId ~= nil and SessionId ~= "" then
		return SessionId
	end
	local Message = nil
	for i = #Messages, 1, -1 do
		Message = Messages[i]
		
		if Message.kind == "assistant_turn" and Message.sessionId ~= nil and (UniverseId == nil or Message.universeId == UniverseId) then
			return Message.sessionId
		end
	end
	return nil
end

local _ = function(p1, p2)
	local Name = if p2 == nil then nil else p2.name
	
	return if typeof(Name) == "string" and Name ~= "" then Name else p1
end

local _ = function(List): boolean
	for _, value in List do
		if value.kind == "user_message" then
			return true
		end
	end
	return false
end

local function usePromptChipViewModel(p1, Current, NoCanEditOnBuild, UseMemoResult)
	-- upvalues: neverGateSend (copy), FFlagBuildEnableFTUXChipsModule (copy), FFlagBuildRequestPromptChipsOnEditModule (copy), GetBuildPromptChipsStoreModule (copy), FFlagBuildExperienceFTUXChipConversationIdTelemetryModule (copy), ReactModule (copy), UseBuildPromptChipRequestsModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), FFlagSendTemplateContextWithPromptModule (copy), SignalsReactModule (copy), PromptChipsStatusModule (copy), FFlagBuildExperienceFTUXChipExhaustedTelemetryModule (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy), list (copy), FFlagBuildExperienceFTUXChipHintCopyModule (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy)
	local PromptChips = {}
	local IsPromptChipsLoading = false
	
	local function OnPromptChipActivated() end
	
	local OnPromptChipExhausted = nil
	local SetComposerText = p1.setComposerText
	local SetPrefilledComposerText = p1.setPrefilledComposerText
	local GuidanceText = nil
	local IsSendGated = false
	local IsSendGatedNow = neverGateSend
	
	if not FFlagBuildEnableFTUXChipsModule and not FFlagBuildRequestPromptChipsOnEditModule then
		return {
			promptChips = PromptChips,
			isPromptChipsLoading = IsPromptChipsLoading,
			onPromptChipActivated = OnPromptChipActivated,
			onPromptChipExhausted = OnPromptChipExhausted,
			onComposerChanged = SetComposerText,
			onPrefilledComposerText = SetPrefilledComposerText,
			guidanceText = GuidanceText,
			isSendGated = IsSendGated,
			isSendGatedNow = IsSendGatedNow
		}
	end
	local BuildPromptChipsStoreModule = GetBuildPromptChipsStoreModule()
	local IsActive: boolean = FFlagBuildEnableFTUXChipsModule and (not NoCanEditOnBuild and (p1.isHistoryHydrationComplete and (not p1.isHistoryLoading and #p1.messages == 0)))
	local Text: string = `{Current.universeId or 0}:{Current.placeId or 0}:{Current.sessionId or "new"}`
	local CurrentSessionId = if FFlagBuildExperienceFTUXChipConversationIdTelemetryModule then p1.currentSessionId else Current.sessionId
	local UseBuildPromptChipRequestsModuleResult = UseBuildPromptChipRequestsModule(BuildPromptChipsStoreModule, {
		isActive = IsActive,
		sessionKey = Text,
		shouldRequestInitialChips = IsActive,
		telemetryGranularity = ReactModule.useMemo(function()
			-- upvalues: Current (copy), CurrentSessionId (copy)
			return {
				universeId = Current.universeId,
				placeId = Current.placeId,
				conversationId = CurrentSessionId
			}
		end, {
			Current.universeId or 0,
			Current.placeId or 0,
			CurrentSessionId or ""
		})
	})
	local UseRefResult = ReactModule.useRef(nil)
	local v1 = 0
	
	local function v121(_) end
	
	local v2 = false
	
	local function v123(_) end
	
	local UseRefResult1 = { current = false }
	local UseRefResult2 = { current = 0 }
	local UseRefResult3 = { current = false }
	local UseRefResult4 = { current = 0 }
	local UseRefResult5 = { current = 0 }
	
	if FFlagBuildExperienceFTUXChipSendGuidanceModule or FFlagSendTemplateContextWithPromptModule then
		UseRefResult4 = ReactModule.useRef(0)
	end
	if FFlagBuildExperienceFTUXChipSendGuidanceModule then
		v1, v121 = ReactModule.useState(0)
		v2, v123 = ReactModule.useState(false)
		UseRefResult1 = ReactModule.useRef(false)
		UseRefResult2 = ReactModule.useRef(0)
		UseRefResult3 = ReactModule.useRef(false)
		UseRefResult5 = ReactModule.useRef(0)
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult2 (ref), UseRefResult4 (ref), FFlagSendTemplateContextWithPromptModule (upval), UseRefResult5 (ref), v121 (ref), v123 (ref), UseRefResult1 (ref), UseRefResult (copy)
			UseRefResult2.current = 0
			UseRefResult4.current = if FFlagSendTemplateContextWithPromptModule then UseRefResult4.current + 1 else 0
			UseRefResult5.current = 0
			v121(0)
			v123(false)
			UseRefResult1.current = false
			UseRefResult.current = nil
		end, { Text })
		SetPrefilledComposerText = ReactModule.useCallback(function(p2)
			-- upvalues: UseRefResult1 (ref), v123 (ref), p1 (copy)
			if p2 ~= "" then
				UseRefResult1.current = true
				v123(true)
			end
			p1.setPrefilledComposerText(p2)
		end, { p1.setPrefilledComposerText })
	end
	if FFlagBuildEnableFTUXChipsModule then
		local UseSignalStateResult = SignalsReactModule.useSignalState(BuildPromptChipsStoreModule.getChips)
		local UseSignalStateResult1 = SignalsReactModule.useSignalState(BuildPromptChipsStoreModule.getStatus)
		PromptChips = if IsActive then UseSignalStateResult else {}
		IsPromptChipsLoading = IsActive and UseSignalStateResult1 == PromptChipsStatusModule.PROMPT_CHIPS_STATUS.Loading
		
		if FFlagSendTemplateContextWithPromptModule then
			ReactModule.useEffect(function()
				-- upvalues: UseMemoResult (copy), IsActive (copy), p1 (copy), UseRefResult4 (ref)
				UseMemoResult.reset()
				
				if IsActive and p1.ftuxRetrySelection ~= nil then
					UseMemoResult.restore(p1.ftuxRetrySelection)
				end
				return function()
					-- upvalues: UseMemoResult (copy), UseRefResult4 (upval)
					UseMemoResult.reset()
					local UseRefResult = UseRefResult4
					UseRefResult.current += 1
				end
			end, { Text, IsActive, UseMemoResult, p1.ftuxRetrySelection })
		end
		OnPromptChipActivated = ReactModule.useCallback(function(p2)
			-- upvalues: p1 (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (upval), FFlagSendTemplateContextWithPromptModule (upval), UseRefResult4 (ref), UseRefResult5 (ref), UseBuildPromptChipRequestsModuleResult (copy), UseRefResult (copy), UseMemoResult (copy), IsActive (copy), UseRefResult2 (ref), v121 (ref)
			local Value = p1.composerText:getValue()
			
			if FFlagBuildExperienceFTUXChipSendGuidanceModule or FFlagSendTemplateContextWithPromptModule then
				local UseRefResult1 = UseRefResult4
				UseRefResult1.current += 1
			end
			local Current = UseRefResult4.current
			local Current1 = UseRefResult5.current
			UseBuildPromptChipRequestsModuleResult.requestChipsForSelection(Value, p2, function(Current2)
				-- upvalues: FFlagBuildExperienceFTUXChipSendGuidanceModule (upval), FFlagSendTemplateContextWithPromptModule (upval), Current (copy), UseRefResult4 (upval), p1 (upval), Value (copy), UseRefResult (upval), UseMemoResult (upval), p2 (copy), Current1 (copy), UseRefResult5 (upval), IsActive (upval), UseRefResult2 (upval), v121 (upval)
				if (not FFlagBuildExperienceFTUXChipSendGuidanceModule and not FFlagSendTemplateContextWithPromptModule or Current == UseRefResult4.current) and p1.composerText:getValue() == Value then
					UseRefResult.current = Current2
					
					if FFlagSendTemplateContextWithPromptModule then
						UseMemoResult.addChip(p2.id or p2.value, Value)
						UseMemoResult.setResolvedPrompt(Current2, Value)
					end
					p1.setComposerText(Current2)
					
					if FFlagBuildExperienceFTUXChipSendGuidanceModule and Current1 == UseRefResult5.current and IsActive and Current2 ~= Value then
						UseRefResult2.current = math.min(UseRefResult2.current + 1, 4)
						v121(UseRefResult2.current)
					end
				end
			end)
		end, {
			p1.composerText, p1.setComposerText, UseBuildPromptChipRequestsModuleResult,
			UseRefResult, UseRefResult4, UseRefResult5, IsActive, UseMemoResult
		})
		
		if FFlagBuildExperienceFTUXChipExhaustedTelemetryModule or FFlagBuildFTUXChipInfiniteScrollModule then
			OnPromptChipExhausted = UseBuildPromptChipRequestsModuleResult.onChipExhausted
		end
	end
	local list1 = list
	
	if FFlagBuildExperienceFTUXChipHintCopyModule then
		local UseLocalizationResult = UseLocalizationFunction({
			genre = LocalizationStringsModule.FTUX_HINT_GENRE,
			artStyle = LocalizationStringsModule.FTUX_HINT_ART_STYLE,
			world = LocalizationStringsModule.FTUX_HINT_WORLD,
			coreLoop = LocalizationStringsModule.FTUX_HINT_CORE_LOOP,
			send = LocalizationStringsModule.FTUX_HINT_SEND
		})
		list1 = {
			UseLocalizationResult.genre,
			UseLocalizationResult.artStyle,
			UseLocalizationResult.world,
			UseLocalizationResult.coreLoop,
			UseLocalizationResult.send
		}
	end
	if FFlagBuildExperienceFTUXChipSendGuidanceModule and IsActive and #p1.composerImages == 0 and #p1.composerResourceAttachments == 0 and (#PromptChips > 0 or IsPromptChipsLoading) then
		local IsNotValueMatch: boolean = v1 == 0 and p1.composerText:getValue() ~= ""
		GuidanceText = if v2 or IsNotValueMatch then nil else list1[v1 + 1]
		IsSendGated = not v2 and (not IsNotValueMatch and v1 < 3)
	end
	if FFlagBuildExperienceFTUXChipSendGuidanceModule then
		UseRefResult3.current = IsSendGated
		IsSendGatedNow = ReactModule.useCallback(function(): boolean
			-- upvalues: UseRefResult3 (ref), UseRefResult1 (ref), UseRefResult2 (ref)
			return UseRefResult3.current and (not UseRefResult1.current and UseRefResult2.current < 3)
		end, {})
	end
	if FFlagBuildRequestPromptChipsOnEditModule or FFlagBuildExperienceFTUXChipSendGuidanceModule then
		SetComposerText = ReactModule.useCallback(function(Current)
			-- upvalues: p1 (copy), UseRefResult (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (upval), UseRefResult5 (ref), UseRefResult1 (ref), v123 (ref), FFlagBuildRequestPromptChipsOnEditModule (upval), UseBuildPromptChipRequestsModuleResult (copy)
			p1.setComposerText(Current)
			
			if UseRefResult.current == Current then
				UseRefResult.current = nil
				
				return
			end
			UseRefResult.current = nil
			
			if FFlagBuildExperienceFTUXChipSendGuidanceModule then
				local UseRefResult2 = UseRefResult5
				UseRefResult2.current += 1
			end
			if FFlagBuildExperienceFTUXChipSendGuidanceModule then
				UseRefResult1.current = true
				v123(true)
			end
			if FFlagBuildRequestPromptChipsOnEditModule then
				UseBuildPromptChipRequestsModuleResult.requestChipsForEdit(Current)
			end
		end, {
			p1.setComposerText,
			UseBuildPromptChipRequestsModuleResult,
			UseRefResult,
			IsActive
		})
	end
	return {
		promptChips = PromptChips,
		isPromptChipsLoading = IsPromptChipsLoading,
		onPromptChipActivated = OnPromptChipActivated,
		onPromptChipExhausted = OnPromptChipExhausted,
		onComposerChanged = SetComposerText,
		onPrefilledComposerText = SetPrefilledComposerText,
		guidanceText = GuidanceText,
		isSendGated = IsSendGated,
		isSendGatedNow = IsSendGatedNow
	}
end

local function useChatOpen(Current)
	-- upvalues: ReactModule (copy), CreatorAgentChatModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	if Current.chatOpenId ~= nil then
		UseRefResult.current = Current.chatOpenId
	end
	local Current1 = UseRefResult.current
	
	if Current1 ~= nil then
		CreatorAgentChatModule.chatOpenTelemetry.open(Current1, Current.universeId)
		
		if Current.universeId ~= nil then
			CreatorAgentChatModule.chatOpenTelemetry.setUniverseId(Current1, Current.universeId)
		end
	end
	ReactModule.useEffect(function()
		-- upvalues: Current1 (copy), CreatorAgentChatModule (upval)
		return if Current1 == nil then nil else function()
			-- upvalues: CreatorAgentChatModule (upval), Current1 (copy)
			CreatorAgentChatModule.chatOpenTelemetry.close(Current1)
		end
	end, { Current1 })
	
	return Current1
end

local function useChatOpenSessionLink(ChatOpenId, Current, CurrentSessionId)
	-- upvalues: ReactModule (copy), CreatorAgentChatModule (copy), SendBuildExperienceEventModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local CurrentSessionId1 = CurrentSessionId or Current.sessionId
	
	if ChatOpenId ~= nil then
		CreatorAgentChatModule.chatOpenTelemetry.setSessionId(ChatOpenId, CurrentSessionId1)
	end
	ReactModule.useEffect(function()
		-- upvalues: ChatOpenId (copy), CurrentSessionId1 (copy), UseRefResult (copy), SendBuildExperienceEventModule (upval), Current (copy)
		if ChatOpenId == nil or CurrentSessionId1 == nil then return end
		local Current1 = UseRefResult.current
		
		if Current1 == nil or Current1.chatOpenId ~= ChatOpenId or Current1.sessionId ~= CurrentSessionId1 then
			UseRefResult.current = { chatOpenId = ChatOpenId, sessionId = CurrentSessionId1 }
			SendBuildExperienceEventModule("CHAT_SESSION_LINKED", {
				universeId = Current.universeId,
				placeId = Current.placeId,
				conversationId = CurrentSessionId1,
				chatOpenId = ChatOpenId
			})
		end
	end, { ChatOpenId, CurrentSessionId1 })
end

local function useAdCampaignCreatedToastView(UniverseId, ConversationId, Callback)
	-- upvalues: ReactModule (copy), SendBuildExperienceEventModule (copy)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: SendBuildExperienceEventModule (upval), UniverseId (copy), ConversationId (copy), Callback (copy)
		SendBuildExperienceEventModule("AD_CAMPAIGN_VIEW_CLICK", { universeId = UniverseId, conversationId = ConversationId }, {
			context = "success_toast",
			isInExperience = if game.GameId == 0 then "false" else "true"
		})
		
		if Callback ~= nil then
			Callback()
		end
	end, { UniverseId, ConversationId, Callback })
	
	return if Callback == nil then nil else UseResult
end

local function useCreatorCreditUpsell(p1, p2, ModelPicker, p3, Callback, ChatOpenId)
	-- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetryModule (copy), ReactModule (copy), UseCreatorCreditChatUpsellViewModelModule (copy), FFlagBuildExperienceModelPickerModule (copy)
	local CurrentSessionId = p2.currentSessionId or p1.target.sessionId
	local IsIsFocusedForCardTelemetry = p1.isFocusedForCardTelemetry ~= false
	local UseResult = if FFlagBuildExperienceAdsAndRobuxTelemetryModule then ReactModule.useCallback(function()
		-- upvalues: Callback (copy)
		if Callback ~= nil then
			Callback("chat_card")
		end
	end, { Callback }) else nil
	
	return UseCreatorCreditChatUpsellViewModelModule({
		namedTier = if FFlagBuildExperienceModelPickerModule and ModelPicker and ModelPicker.selectedId == "advanced" and (not ModelPicker.internalTesting or not ModelPicker.internalTesting.isSelected) then "advanced" else nil,
		onOpenCreatorCreditPage = if UseResult == nil or Callback == nil then Callback else UseResult,
		outOfCreditsPromptFailureCount = if FFlagBuildExperienceModelPickerModule then if p2.fundingFailure then p2.fundingFailure.count else nil else p3.count,
		outOfCreditsPromptFailureReason = if FFlagBuildExperienceModelPickerModule then if p2.fundingFailure then p2.fundingFailure.reason else nil else p3.reason,
		isAssistantResponding = p2.isAssistantResponding,
		telemetry = if FFlagBuildExperienceAdsAndRobuxTelemetryModule then ReactModule.useMemo(function()
			-- upvalues: p1 (copy), CurrentSessionId (copy), ChatOpenId (copy), IsIsFocusedForCardTelemetry (copy)
			return {
				context = "chat_card",
				granularity = {
					universeId = p1.target.universeId,
					placeId = p1.target.placeId,
					conversationId = CurrentSessionId,
					chatOpenId = ChatOpenId
				},
				isSurfaceVisible = IsIsFocusedForCardTelemetry
			}
		end, {
			p1.target.universeId,
			p1.target.placeId,
			CurrentSessionId,
			ChatOpenId,
			IsIsFocusedForCardTelemetry
		}) else nil
	})
end

local function useChatPromptDraft(p1, p2, p3)
	-- upvalues: FFlagBuildExperienceMonetizationNativeUIModule (copy), UseBuildPromptDraftModule (copy), FFlagBuildExperienceDeveloperProductContextModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), FFlagBuildExperienceManageDevProductModule (copy), FFlagBuildInspirationTabModule (copy)
	if FFlagBuildExperienceMonetizationNativeUIModule then
		UseBuildPromptDraftModule(p1.target.universeId, p1.target.sessionId, p3.onPrefilledComposerText, p2.sendMessage, p1.isFocused ~= false, if FFlagBuildExperienceDeveloperProductContextModule then p2 else nil, if FFlagBuildChatAttachmentTelemetryModule then "build_chat_page" else nil)
		
		return
	end
	if FFlagBuildExperienceManageDevProductModule or FFlagBuildInspirationTabModule then
		UseBuildPromptDraftModule(p1.target.universeId, p1.target.sessionId, p3.onPrefilledComposerText, p2.sendMessage, nil, if FFlagBuildExperienceDeveloperProductContextModule then p2 else nil, if FFlagBuildChatAttachmentTelemetryModule then "build_chat_page" else nil)
	end
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), useUniverseSummary (copy), GetBuildOverflowMenuStoreModule (copy), GetCreatorAgentResumeStoreModule (copy), ReactModule (copy), FFlagBuildExperienceCompactEmptyStateModule (copy), BuildAppStorageKeyEngineFeature (copy), BuildAppStorageModule (copy), UserInputService (copy), GuiService (copy), PermissionsProtocol (copy), MessageBusService (copy), RealtimeMessageId (copy), Default (copy), FFlagBuildCheckGamePermissionsModule (copy), UseGamePermissionsModule (copy), FFlagBuildExperienceChatOpenIdModule (copy), useChatOpen (copy), FFlagBuildExperienceModelPickerModule (copy), GetBuildModelSelectionStoreModule (copy), CreatorAgentChatModule (copy), FFlagBuildAdUpsellModule (copy), GetAdUpsellEventStoreModule (copy), FFlagSendTemplateContextWithPromptModule (copy), FtuxChipSelectionModule (copy), UseChatSessionCoreModule (copy), FFlagBuildDisableNewGameComposerAutoFocusModule (copy), FFlagBuildExperiencePromptQueueModule (copy), UsePromptQueueModule (copy), UseKeepComposerFocusOnSendModule (copy), useChatOpenSessionLink (copy), FFlagBuildExperienceComposerDictationModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), UseDictationTelemetryGranularityModule (copy), FFlagBuildChatCardCarouselModule (copy), FFlagBuildChatCardCarouselTelemetryModule (copy), UseBuildChatCarouselCardsModule (copy), usePromptChipViewModel (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), UseBuildModelSelectionModule (copy), FFlagBuildExperienceAnalytics (copy), useChatPromptDraft (copy), UseChatPlaytestFooterModule (copy), UniverseConfigurationModule (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (copy), FFlagEnableBuildAdPromotionModule (copy), useCreatorCreditUpsell (copy), GameConfigurationLabelsModule (copy), FFlagBuildExperienceLibrary (copy), getResolvedSessionId (copy), UseAdUpsellChatViewModelModule (copy), config1 (copy), useAdCampaignCreatedToastView (copy), FFlagBuildAgentAdCampaignCardModule (copy), UseAgentAdCampaignChatViewModelModule (copy), config2 (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), UseSuggestedContentRatingAttentionModule (copy), FFlagBuildExperienceUnreadServiceModule (copy), FFlagBuildPublishSheetReturnOnBackModule (copy), FFlagBuildExperiencePlaytestCardPublishCtaModule (copy), SendBuildExperienceEventModule (copy), config (copy), FFlagBuildExperienceFTUXLandingCardModule (copy), UseIsNewBuildUserModule (copy), FFlagBuildAdsFundedNotCreatedError (copy), FFlagBuildChatPasteAsAttachmentModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildChatAttachPhotosModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseUniverseSummaryResult = useUniverseSummary(p1.target.universeId)
	local BuildOverflowMenuStoreModule = GetBuildOverflowMenuStoreModule()
	local CreatorAgentResumeStoreModule = GetCreatorAgentResumeStoreModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local v1 = false
	
	local function v158(_) end
	
	if FFlagBuildExperienceCompactEmptyStateModule then
		v1, v158 = ReactModule.useState(false)
	end
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(function()
		-- upvalues: BuildAppStorageKeyEngineFeature (upval), BuildAppStorageModule (upval)
		return BuildAppStorageKeyEngineFeature and BuildAppStorageModule.isPushNotificationsUpsellDismissedPermanently()
	end)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(false)
	local UseStateResult6, UseStateResult2_5 = ReactModule.useState(false)
	local UseStateResult7, UseStateResult2_6 = ReactModule.useState(function()
		-- upvalues: BuildAppStorageKeyEngineFeature (upval), BuildAppStorageModule (upval)
		return BuildAppStorageKeyEngineFeature and BuildAppStorageModule.wasPushNotificationsUpsellShownToday()
	end)
	local UseStateResult8, UseStateResult2_7 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(false)
	local UseStateResult9, UseStateResult2_8 = ReactModule.useState(if UserInputService.OnScreenKeyboardVisible then math.max(0, UserInputService.OnScreenKeyboardPosition.Y - GuiService:GetGuiInset().Y) else 0)
	local UseStateResult10, UseStateResult2_9 = ReactModule.useState(0)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: PermissionsProtocol (upval), UseRefResult (copy), UseStateResult2_2 (copy), UseStateResult2_5 (copy)
		return PermissionsProtocol.default:hasPermissions({ PermissionsProtocol.Permissions.POST_NOTIFICATIONS }):andThen(function(Result)
			-- upvalues: UseRefResult (upval), UseStateResult2_2 (upval), PermissionsProtocol (upval), UseStateResult2_5 (upval)
			if UseRefResult.current then
				UseStateResult2_2(Result.status)
				
				if Result.status == PermissionsProtocol.Status.AUTHORIZED then
					UseStateResult2_5(false)
				end
			end
		end, function() end)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseResult (copy), MessageBusService (upval), RealtimeMessageId (upval)
		UseRefResult.current = true
		UseResult()
		local SubscribeResult = MessageBusService:Subscribe(RealtimeMessageId, UseResult, false, true)
		
		return function()
			-- upvalues: UseRefResult (upval), SubscribeResult (copy)
			UseRefResult.current = false
			SubscribeResult:Disconnect()
		end
	end, { UseResult })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult5 (copy), UseStateResult2_4 (copy), PermissionsProtocol (upval), UseRefResult (copy), UseStateResult2_2 (copy), UseStateResult2_5 (copy)
		if not UseStateResult5 then
			UseStateResult2_4(true)
			PermissionsProtocol.default:requestPermissions({ PermissionsProtocol.Permissions.POST_NOTIFICATIONS }):andThen(function(Result)
				-- upvalues: UseRefResult (upval), UseStateResult2_2 (upval), PermissionsProtocol (upval), UseStateResult2_5 (upval), UseStateResult2_4 (upval)
				if not UseRefResult.current then return end
				UseStateResult2_2(Result.status)
				
				if Result.status == PermissionsProtocol.Status.DENIED then
					UseStateResult2_5(true)
				end
				UseStateResult2_4(false)
			end, function()
				-- upvalues: UseRefResult (upval), UseStateResult2_4 (upval)
				if UseRefResult.current then
					UseStateResult2_4(false)
				end
			end)
			
			return
		end
	end, { UseStateResult5 })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: Default (upval)
		Default:switchToSettingsApp():catch(function() end)
	end, {})
	local UseResult3 = ReactModule.useCallback(function()
		-- upvalues: BuildAppStorageKeyEngineFeature (upval), BuildAppStorageModule (upval), UseStateResult2_3 (copy)
		if BuildAppStorageKeyEngineFeature then
			BuildAppStorageModule.markPushNotificationsUpsellDismissedPermanently()
		end
		UseStateResult2_3(true)
	end, {})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_8 (copy), UserInputService (upval), GuiService (upval)
		UseStateResult2_8(if UserInputService.OnScreenKeyboardVisible then math.max(0, UserInputService.OnScreenKeyboardPosition.Y - GuiService:GetGuiInset().Y) else 0)
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseResult4 (copy), UserInputService (upval)
		UseResult4()
		local Connection = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(UseResult4)
		local Connection1 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(UseResult4)
		local Connection2 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition"):Connect(UseResult4)
		
		return function()
			-- upvalues: Connection (copy), Connection1 (copy), Connection2 (copy)
			Connection:Disconnect()
			Connection1:Disconnect()
			Connection2:Disconnect()
		end
	end, { UseResult4 })
	local UseResult5 = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseStateResult2_9 (copy)
		UseStateResult2_9(Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y)
	end, {})
	local UseResult6 = ReactModule.useCallback(function(ScrollFrame)
		-- upvalues: UseStateResult2_1 (copy), FFlagBuildExperienceCompactEmptyStateModule (upval), v158 (ref)
		local Y: number = ScrollFrame.AbsoluteWindowSize.Y
		UseStateResult2_1(Y > 0 and Y < ScrollFrame.AbsoluteCanvasSize.Y)
		
		if FFlagBuildExperienceCompactEmptyStateModule then
			v158(Y > 0 and Y < 126)
		end
	end, {})
	local Largest: number = if UseStateResult9 <= 0 or UseStateResult10 <= 0 then 0 else math.max(0, UseStateResult10 - UseStateResult9)
	local IsIsNewGameTarget = p1.target.isNewGameTarget == true
	local ChatPermissions = nil
	local NoCanEditOnBuild = false
	local v2 = false
	local NoCanEdit = false
	local NoCanEdit1 = false
	local NoCanAdvertise = false
	
	if FFlagBuildCheckGamePermissionsModule then
		local UseGamePermissionsModuleResult, UseGamePermissionsModuleResult2 = UseGamePermissionsModule({
			universeId = p1.target.universeId,
			isNewGame = IsIsNewGameTarget
		})
		ChatPermissions = UseGamePermissionsModuleResult
		NoCanEditOnBuild = not UseGamePermissionsModuleResult.canEditOnBuild
		v2 = UseGamePermissionsModuleResult2
		NoCanEdit = not UseGamePermissionsModuleResult.canEdit
		NoCanEdit1 = not UseGamePermissionsModuleResult.canEdit
		NoCanAdvertise = not UseGamePermissionsModuleResult.canAdvertise
	end
	local UseChatOpenResult = if FFlagBuildExperienceChatOpenIdModule then useChatOpen(p1.target) else nil
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), UseUniverseSummaryResult (copy), FFlagBuildExperienceModelPickerModule (upval), FFlagBuildExperienceChatOpenIdModule (upval), UseChatOpenResult (copy)
		local ExperienceName = p1.target.experienceName
		local Name = if UseUniverseSummaryResult == nil then nil else UseUniverseSummaryResult.name
		
		return {
			universeId = p1.target.universeId,
			placeId = p1.target.placeId,
			sessionId = p1.target.sessionId,
			experienceName = if typeof(Name) == "string" and Name ~= "" then Name else ExperienceName,
			isNewGameTarget = p1.target.isNewGameTarget,
			modelSelectionDraftId = if FFlagBuildExperienceModelPickerModule then p1.target.modelSelectionDraftId else nil,
			creatorName = p1.target.creatorName,
			gameIcon = p1.target.gameIcon,
			chatOpenId = if FFlagBuildExperienceChatOpenIdModule then UseChatOpenResult else nil
		}
	end, {
		p1.target.universeId, p1.target.placeId, p1.target.sessionId,
		p1.target.experienceName, p1.target.isNewGameTarget,
		p1.target.modelSelectionDraftId, p1.target.creatorName, p1.target.gameIcon,
		UseUniverseSummaryResult,
		if FFlagBuildExperienceChatOpenIdModule then UseChatOpenResult else nil
	})
	local UseResult7 = ReactModule.useCallback(function(Current)
		-- upvalues: FFlagBuildExperienceModelPickerModule (upval), UseMemoResult (copy), GetBuildModelSelectionStoreModule (upval), FFlagBuildExperienceChatOpenIdModule (upval), CreatorAgentChatModule (upval), p1 (copy)
		if FFlagBuildExperienceModelPickerModule and UseMemoResult.modelSelectionDraftId ~= nil then
			GetBuildModelSelectionStoreModule(false).promoteDraft(UseMemoResult.modelSelectionDraftId, Current.universeId)
		end
		if FFlagBuildExperienceChatOpenIdModule and UseMemoResult.chatOpenId ~= nil then
			CreatorAgentChatModule.chatOpenTelemetry.setUniverseId(UseMemoResult.chatOpenId, Current.universeId)
		end
		if p1.onNavigateToResolvedTarget ~= nil then
			p1.onNavigateToResolvedTarget({
				universeId = Current.universeId,
				placeId = Current.placeId,
				sessionId = Current.sessionId,
				experienceName = UseMemoResult.experienceName,
				isNewGameTarget = UseMemoResult.isNewGameTarget,
				modelSelectionDraftId = if FFlagBuildExperienceModelPickerModule then UseMemoResult.modelSelectionDraftId else nil,
				creatorName = UseMemoResult.creatorName,
				gameIcon = UseMemoResult.gameIcon,
				chatOpenId = if FFlagBuildExperienceChatOpenIdModule then UseMemoResult.chatOpenId else nil
			})
		end
	end, if FFlagBuildExperienceModelPickerModule then { p1.onNavigateToResolvedTarget, UseMemoResult } else {
		p1.onNavigateToResolvedTarget, UseMemoResult.experienceName,
		UseMemoResult.isNewGameTarget, UseMemoResult.creatorName,
		UseMemoResult.gameIcon,
		if FFlagBuildExperienceChatOpenIdModule then UseMemoResult.chatOpenId else nil
	})
	local UseStateResult11, UseStateResult2_10 = ReactModule.useState({ count = 0, reason = nil })
	local UseResult8 = ReactModule.useCallback(function(OutOfCredits, Reason)
		-- upvalues: CreatorAgentChatModule (upval), UseStateResult2_10 (copy)
		if OutOfCredits == CreatorAgentChatModule.ErrorCodes.OutOfCredits then
			UseStateResult2_10(function(p2)
				-- upvalues: Reason (copy)
				return { count = p2.count + 1, reason = Reason }
			end)
		end
	end, {})
	local AdUpsellEventStoreModule = if FFlagBuildAdUpsellModule then GetAdUpsellEventStoreModule(false) else nil
	local UseMemoResult1 = if FFlagSendTemplateContextWithPromptModule then ReactModule.useMemo(FtuxChipSelectionModule.create, {
		p1.target.universeId or 0,
		p1.target.placeId or 0,
		p1.target.sessionId or "new"
	}) else nil
	local UseChatSessionCoreModuleResult = UseChatSessionCoreModule({
		universeId = p1.target.universeId,
		placeId = p1.target.placeId,
		sessionId = p1.target.sessionId,
		autoFocusComposer = not FFlagBuildDisableNewGameComposerAutoFocusModule and IsIsNewGameTarget,
		createUniverseOnFirstPrompt = IsIsNewGameTarget,
		modelSelectionDraftId = if FFlagBuildExperienceModelPickerModule then UseMemoResult.modelSelectionDraftId else nil,
		onProjectResolved = UseResult7,
		onPromptFailure = if FFlagBuildExperienceModelPickerModule then nil else UseResult8,
		trackAdUpsellTurns = FFlagBuildAdUpsellModule,
		onAssistantTurnCompleted = if FFlagBuildAdUpsellModule then ReactModule.useCallback(function(p2)
			-- upvalues: AdUpsellEventStoreModule (copy)
			if AdUpsellEventStoreModule ~= nil then
				AdUpsellEventStoreModule.reportAssistantTurnCompleted(p2)
			end
		end, { AdUpsellEventStoreModule }) else nil,
		sendMessageWhen = not NoCanEditOnBuild,
		enablesPromptQueue = if FFlagBuildExperiencePromptQueueModule then true else nil,
		ftuxChipSelection = UseMemoResult1
	})
	local Tbl = nil
	
	if FFlagBuildExperiencePromptQueueModule then
		Tbl = UsePromptQueueModule(UseChatSessionCoreModuleResult, {
			universeId = p1.target.universeId,
			isVisible = p1.isFocused ~= false
		})
		local UseKeepComposerFocusOnSendModuleResult, UseKeepComposerFocusOnSendModuleResult2 = UseKeepComposerFocusOnSendModule({
			isOpen = true,
			enabled = Tbl ~= nil,
			textBoxRef = UseChatSessionCoreModuleResult.textBoxRef,
			onSend = if Tbl == nil then UseChatSessionCoreModuleResult.sendMessage else Tbl.onSend,
			onQueue = if Tbl == nil then nil else Tbl.onQueue
		})
		
		if Tbl ~= nil then
			local Copy = table.clone(Tbl)
			Copy.onSend = UseKeepComposerFocusOnSendModuleResult
			Copy.onQueue = UseKeepComposerFocusOnSendModuleResult2
			Tbl = Copy
		end
	end
	if FFlagBuildExperienceChatOpenIdModule then
		useChatOpenSessionLink(UseChatOpenResult, p1.target, UseChatSessionCoreModuleResult.currentSessionId)
	end
	local IsChatEmpty = #UseChatSessionCoreModuleResult.messages == 0
	local UniverseId = p1.target.universeId
	local PlaceId = p1.target.placeId
	local SessionId = p1.target.sessionId
	local CurrentSessionId = UseChatSessionCoreModuleResult.currentSessionId
	local UseDictationTelemetryGranularityModuleResult = if FFlagBuildExperienceComposerDictationModule or FFlagBuildChatAttachmentTelemetryModule then UseDictationTelemetryGranularityModule(UniverseId, PlaceId, CurrentSessionId or SessionId) else nil
	local Cards = nil
	local UseResult9 = nil
	local OnSelectedIndexChanged = nil
	
	if FFlagBuildChatCardCarouselModule then
		local UseResult10 = if FFlagSendTemplateContextWithPromptModule then ReactModule.useCallback(function(p2)
			-- upvalues: UseMemoResult1 (ref)
			local UseMemoResult = UseMemoResult1
			
			if p2 == nil then
				UseMemoResult.reset()
				
				return
			else
				UseMemoResult.restore({
					typedText = false,
					chips = p2.chipsUsedForGeneration,
					resolvedPrompt = p2.prompt
				})
			end
		end, { UseMemoResult1 }) else nil
		local NoV187: boolean = IsChatEmpty and (not UseChatSessionCoreModuleResult.isHistoryLoading and not v2)
		local UseResult11 = nil
		
		if FFlagBuildChatCardCarouselTelemetryModule then
			local UseRefResult2 = ReactModule.useRef({})
			UseRefResult2.current = {
				universeId = UniverseId,
				placeId = PlaceId,
				conversationId = CurrentSessionId or SessionId,
				chatOpenId = UseChatOpenResult
			}
			UseResult11 = ReactModule.useCallback(function()
				-- upvalues: UseRefResult2 (copy)
				return UseRefResult2.current
			end, {})
		end
		local UseBuildChatCarouselCardsModuleResult = UseBuildChatCarouselCardsModule(nil, UseResult10, p1.isFocusedForCarousel ~= false, NoV187, UseResult11)
		Cards = UseBuildChatCarouselCardsModuleResult.cards
		OnSelectedIndexChanged = UseBuildChatCarouselCardsModuleResult.onSelectedIndexChanged
	end
	local UsePromptChipViewModelResult = usePromptChipViewModel(UseChatSessionCoreModuleResult, p1.target, NoCanEditOnBuild, UseMemoResult1)
	
	if FFlagBuildChatCardCarouselModule then
		local OnPrefilledComposerTextFunction = UsePromptChipViewModelResult.onPrefilledComposerText
		UseResult9 = ReactModule.useCallback(function(p2)
			-- upvalues: UseChatSessionCoreModuleResult (copy), OnPrefilledComposerTextFunction (copy)
			if p2 == "" then
				UseChatSessionCoreModuleResult.setComposerText(p2)
				
				return
			else
				OnPrefilledComposerTextFunction(p2)
			end
		end, {
			UseChatSessionCoreModuleResult.setComposerText,
			OnPrefilledComposerTextFunction
		})
	end
	local PromptChips = UsePromptChipViewModelResult.promptChips
	local IsPromptChipsLoading = UsePromptChipViewModelResult.isPromptChipsLoading
	local OnPromptChipActivated = UsePromptChipViewModelResult.onPromptChipActivated
	local OnPromptChipExhausted = UsePromptChipViewModelResult.onPromptChipExhausted
	local OnComposerChanged = UsePromptChipViewModelResult.onComposerChanged
	local IsSendGated = UsePromptChipViewModelResult.isSendGated
	local UseResult12 = if FFlagBuildExperienceFTUXChipSendGuidanceModule then ReactModule.useCallback(function()
		-- upvalues: UsePromptChipViewModelResult (copy), UseChatSessionCoreModuleResult (copy)
		return not UsePromptChipViewModelResult.isSendGatedNow() and UseChatSessionCoreModuleResult.sendMessage()
	end, {
		UsePromptChipViewModelResult.isSendGatedNow,
		UseChatSessionCoreModuleResult.sendMessage
	}) else UseChatSessionCoreModuleResult.sendMessage
	local UseBuildModelSelectionModuleResult = if FFlagBuildExperienceModelPickerModule then UseBuildModelSelectionModule(p1.target.universeId, p1.target.modelSelectionDraftId, p1.modelPicker, UseChatSessionCoreModuleResult.modelSessionModels, UseChatSessionCoreModuleResult.hasPreparedModelSession, UseChatSessionCoreModuleResult.internalTesting) else nil
	
	if FFlagBuildExperienceAnalytics then
		local UseRefResult1 = ReactModule.useRef(false)
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UseRefResult1 (copy), UseChatSessionCoreModuleResult (copy)
			local InitialPrompt = p1.initialPrompt
			
			if UseRefResult1.current or InitialPrompt == nil or InitialPrompt == "" then return end
			UseChatSessionCoreModuleResult.setComposerText(InitialPrompt)
			
			if UseChatSessionCoreModuleResult.sendMessage() then
				UseRefResult1.current = true
			end
		end, {
			p1.initialPrompt,
			UseChatSessionCoreModuleResult.sendMessage,
			UseChatSessionCoreModuleResult.setComposerText
		})
	end
	useChatPromptDraft(p1, UseChatSessionCoreModuleResult, UsePromptChipViewModelResult)
	local BuildChatPlaytestCta = UseChatPlaytestFooterModule(UseChatSessionCoreModuleResult, "BuildChatPlaytestCta")
	local SubagentTaskState = UseChatSessionCoreModuleResult.subagentTaskState
	local HasTaskGroups: boolean = SubagentTaskState ~= nil and #SubagentTaskState.groups > 0
	local Flag = false
	
	for _, message in UseChatSessionCoreModuleResult.messages do
		if message.kind == "user_message" then
			Flag = true
			break
		end
	end
	local NoUseStateResult7 = UseStateResult3 == PermissionsProtocol.Status.DENIED and (not UseStateResult4 and (not UseStateResult7 or UseStateResult8))
	local UseRefResult3 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: BuildAppStorageKeyEngineFeature (upval), NoUseStateResult7 (copy), Flag (copy), UseChatSessionCoreModuleResult (copy), UseStateResult8 (copy), UseStateResult2_7 (copy), UseStateResult2_6 (copy), BuildAppStorageModule (upval)
		if not BuildAppStorageKeyEngineFeature then
			return function() end
		end
		local IsAssistantResponding = NoUseStateResult7 and (Flag and UseChatSessionCoreModuleResult.isAssistantResponding)
		
		if IsAssistantResponding and not UseStateResult8 then
			UseStateResult2_7(true)
			UseStateResult2_6(true)
			BuildAppStorageModule.markPushNotificationsUpsellShown()
		elseif not IsAssistantResponding and UseStateResult8 then
			UseStateResult2_7(false)
		end
		return function() end
	end, {
		NoUseStateResult7,
		Flag,
		UseChatSessionCoreModuleResult.isAssistantResponding,
		UseStateResult7,
		UseStateResult8
	})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseRefResult3 (copy), UseChatSessionCoreModuleResult (copy), FFlagBuildAdUpsellModule (upval), UseRefResult (copy), UniverseConfigurationModule (upval)
		local UniverseId = p1.target.universeId
		local NoIsAssistantResponding: boolean = UseRefResult3.current and not UseChatSessionCoreModuleResult.isAssistantResponding
		UseRefResult3.current = UseChatSessionCoreModuleResult.isAssistantResponding
		
		if not NoIsAssistantResponding or UniverseId == nil or UniverseId == 0 then
			return function() end
		end
		if FFlagBuildAdUpsellModule then
			task.defer(function()
				-- upvalues: UseRefResult (upval), UniverseId (copy), UniverseConfigurationModule (upval)
				if UseRefResult.current then
					local UniverseConfigurationStore = UniverseConfigurationModule.getUniverseConfigurationStore()
					
					if UniverseConfigurationStore.getSummary(UniverseId).data(false) ~= nil then
						UniverseConfigurationStore.fetchSummary(UniverseId)
					end
				end
			end)
		else
			local UniverseConfigurationStore = UniverseConfigurationModule.getUniverseConfigurationStore()
			
			if UniverseConfigurationStore.getSummary(UniverseId).data(false) ~= nil then
				UniverseConfigurationStore.fetchSummary(UniverseId)
			end
		end
		return function() end
	end, {
		p1.target.universeId,
		UseChatSessionCoreModuleResult.isAssistantResponding
	})
	ReactModule.useEffect(function()
		-- upvalues: FFlagBuildExperienceMonetizationNativeUIModule (upval), p1 (copy), CreatorAgentResumeStoreModule (copy)
		if FFlagBuildExperienceMonetizationNativeUIModule and p1.isFocused == false then return end
		CreatorAgentResumeStoreModule.setActiveTarget({
			universeId = p1.target.universeId,
			sessionId = p1.target.sessionId
		})
		
		return function()
			-- upvalues: CreatorAgentResumeStoreModule (upval)
			CreatorAgentResumeStoreModule.setActiveTarget(nil)
		end
	end, if FFlagBuildExperienceMonetizationNativeUIModule then {
		CreatorAgentResumeStoreModule,
		p1.target.universeId or false,
		p1.target.sessionId or false,
		p1.isFocused ~= false
	} else {
		CreatorAgentResumeStoreModule,
		p1.target.universeId,
		p1.target.sessionId
	})
	local UseResult13 = ReactModule.useCallback(function()
		-- upvalues: UseChatSessionCoreModuleResult (copy)
		if UseChatSessionCoreModuleResult.textBoxRef.current then
			UseChatSessionCoreModuleResult.textBoxRef.current.releaseFocus()
		end
	end, { UseChatSessionCoreModuleResult.textBoxRef })
	local UseResult14 = ReactModule.useCallback(function(p2)
		-- upvalues: UseResult13 (copy), p1 (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (upval)
		UseResult13()
		
		if p1.onOpenCreatorCreditPage ~= nil then
			if FFlagBuildExperienceAdsAndRobuxTelemetryModule and p2 ~= nil then
				p1.onOpenCreatorCreditPage(p2)
				
				return
			end
			p1.onOpenCreatorCreditPage()
		end
	end, { UseResult13, p1.onOpenCreatorCreditPage })
	local UseResult15 = if p1.onOpenCreatorCreditPage == nil then nil else UseResult14
	local UseResult16 = if FFlagEnableBuildAdPromotionModule then ReactModule.useCallback(function()
		-- upvalues: UseResult13 (copy), p1 (copy)
		UseResult13()
		
		if p1.onOpenGetUsersPage ~= nil then
			p1.onOpenGetUsersPage()
		end
	end, { UseResult13, p1.onOpenGetUsersPage }) else nil
	local UseResult17 = if p1.onOpenGetUsersPage == nil then nil else UseResult16
	local UseCreatorCreditUpsellResult = useCreatorCreditUpsell(p1, UseChatSessionCoreModuleResult, UseBuildModelSelectionModuleResult, UseStateResult11, UseResult15, UseChatOpenResult)
	local IsAudienceMatch: boolean = if FFlagBuildAdUpsellModule then GameConfigurationLabelsModule.getAudience(UseUniverseSummaryResult) == UniverseConfigurationModule.PrivacyType.Public else FFlagEnableBuildAdPromotionModule and GameConfigurationLabelsModule.getAudience(UseUniverseSummaryResult) == UniverseConfigurationModule.PrivacyType.Public
	local ResolvedSessionId = if FFlagBuildAdUpsellModule or FFlagBuildExperienceLibrary then getResolvedSessionId(UseChatSessionCoreModuleResult.messages, p1.target.sessionId, p1.target.universeId) else nil
	local UseAdUpsellChatViewModelModuleResult = if FFlagBuildAdUpsellModule then UseAdUpsellChatViewModelModule({
		messages = UseChatSessionCoreModuleResult.messages,
		isHistoryExhausted = UseChatSessionCoreModuleResult.isHistoryExhausted,
		sessionId = ResolvedSessionId,
		isPublic = IsAudienceMatch,
		isPageVisible = p1.isFocused ~= false,
		universeId = p1.target.universeId
	}) else config1
	local UseAdCampaignCreatedToastViewResult = if FFlagBuildExperienceAdsAndRobuxTelemetryModule then useAdCampaignCreatedToastView(p1.target.universeId, ResolvedSessionId, UseResult17) else nil
	local UseAgentAdCampaignChatViewModelModuleResult = if FFlagBuildAgentAdCampaignCardModule then UseAgentAdCampaignChatViewModelModule({
		universeId = p1.target.universeId,
		sessionId = ResolvedSessionId,
		isPageVisible = p1.isFocused ~= false
	}) else config2
	local UseSuggestedContentRatingAttentionModuleResult = if FFlagBuildExperienceSuggestedContentRatingModule then UseSuggestedContentRatingAttentionModule(p1.target.universeId, p1.isFocusedForRatingDots) else nil
	
	if FFlagBuildExperienceUnreadServiceModule then
		local UnreadStore = CreatorAgentChatModule.getUnreadStore(false)
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), UnreadStore (copy)
			local UniverseId: number = p1.target.universeId
			
			return if p1.isFocused == false or UniverseId == nil or UniverseId <= 0 then nil else function()
				-- upvalues: UnreadStore (upval), UniverseId (copy)
				UnreadStore.acknowledge({
					kind = "game",
					event = "leaveChat",
					universeId = tostring(UniverseId)
				})
			end
		end, {
			UnreadStore,
			p1.isFocused ~= false,
			p1.target.universeId or false
		})
	end
	local UseResult18 = ReactModule.useCallback(function(p2)
		-- upvalues: UseResult13 (copy), p1 (copy), FFlagBuildPublishSheetReturnOnBackModule (upval)
		if p2.type == "openPage" then
			UseResult13()
			
			if p1.onOpenConfigurationPage then
				p1.onOpenConfigurationPage(p2.page, if FFlagBuildPublishSheetReturnOnBackModule then p2.onReturn else nil)
				
				return
			end
		elseif p2.type == "openInvitePicker" then
			UseResult13()
			
			if p1.onOpenInvitePicker then
				p1.onOpenInvitePicker()
				
				return
			end
		elseif p2.type == "openInviteManagement" then
			UseResult13()
			
			if p1.onOpenInviteManagement then
				p1.onOpenInviteManagement()
			end
		end
	end, {
		UseResult13,
		p1.onOpenConfigurationPage,
		p1.onOpenInvitePicker,
		p1.onOpenInviteManagement
	})
	local UseResult19 = if FFlagBuildExperiencePlaytestCardPublishCtaModule then ReactModule.useCallback(function()
		-- upvalues: SendBuildExperienceEventModule (upval), p1 (copy), UseChatSessionCoreModuleResult (copy), UseResult18 (copy)
		SendBuildExperienceEventModule("PUBLISH_CLICK", {
			universeId = p1.target.universeId,
			placeId = UseChatSessionCoreModuleResult.playtestPlaceId,
			conversationId = UseChatSessionCoreModuleResult.currentSessionId or p1.target.sessionId
		}, { context = "chat_widget" })
		UseResult18({ type = "openPage", page = "publish" })
	end, {
		UseResult18,
		UseChatSessionCoreModuleResult.playtestPlaceId,
		UseChatSessionCoreModuleResult.currentSessionId,
		p1.target.universeId,
		p1.target.sessionId
	}) else nil
	
	return {
		target = UseMemoResult,
		agentSpecVersion = UseChatSessionCoreModuleResult.agentSpecVersion,
		setAgentSpecVersion = UseChatSessionCoreModuleResult.setAgentSpecVersion,
		keyboardOverlap = Largest,
		onPageMetricsChanged = UseResult5,
		selectedChipGroupName = UseStateResult,
		onChipActivated = ReactModule.useCallback(function(p2)
			-- upvalues: UseResult13 (copy), UseStateResult2 (copy)
			UseResult13()
			UseStateResult2(p2)
		end, { UseResult13 }),
		onChipBottomSheetClose = function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(nil)
		end,
		onClose = ReactModule.useCallback(function()
			-- upvalues: UseResult13 (copy), p1 (copy)
			UseResult13()
			p1.onClose()
		end, { UseResult13, p1.onClose }),
		onOpenLibrary = ReactModule.useCallback(function()
			-- upvalues: UseResult13 (copy), p1 (copy), ResolvedSessionId (copy)
			UseResult13()
			
			if p1.onOpenLibrary ~= nil then
				p1.onOpenLibrary(ResolvedSessionId)
			end
		end, { UseResult13, p1.onOpenLibrary, ResolvedSessionId }),
		isLibraryDisabled = FFlagBuildExperienceLibrary and (p1.target.universeId == nil or NoCanEdit),
		onOverflowMenuAction = UseResult18,
		onPlayActivated = ReactModule.useCallback(function()
			-- upvalues: SendBuildExperienceEventModule (upval), p1 (copy), UseChatSessionCoreModuleResult (copy)
			SendBuildExperienceEventModule("PLAYTEST_CLICK", {
				universeId = p1.target.universeId,
				placeId = UseChatSessionCoreModuleResult.playtestPlaceId,
				conversationId = UseChatSessionCoreModuleResult.currentSessionId or p1.target.sessionId
			}, { context = "app_header" })
			
			if UseChatSessionCoreModuleResult.launchPlaytest then
				UseChatSessionCoreModuleResult.launchPlaytest("BuildChatPage")
			end
		end, {
			UseChatSessionCoreModuleResult.launchPlaytest,
			UseChatSessionCoreModuleResult.playtestPlaceId,
			UseChatSessionCoreModuleResult.currentSessionId,
			p1.target.universeId,
			p1.target.sessionId
		}),
		onOpenAgentsPage = ReactModule.useCallback(function()
			-- upvalues: UseResult13 (copy), p1 (copy), SubagentTaskState (copy), config (upval)
			UseResult13()
			p1.onOpenAgentsPage(SubagentTaskState or config)
		end, { UseResult13, p1.onOpenAgentsPage, SubagentTaskState }),
		onOpenCreatorCreditPage = UseResult15,
		onOpenGetUsersPage = UseResult17,
		onAdCampaignCreatedToastView = UseAdCampaignCreatedToastViewResult,
		isUniversePublic = IsAudienceMatch,
		buildOverflowMenuStore = BuildOverflowMenuStoreModule,
		messages = UseChatSessionCoreModuleResult.messages,
		localToolActions = UseChatSessionCoreModuleResult.localToolActions,
		answerForm = UseChatSessionCoreModuleResult.answerForm,
		onSubmitAnswerText = UseChatSessionCoreModuleResult.submitAnswerText,
		clockBinding = UseChatSessionCoreModuleResult.clockBinding,
		onPlaytest = BuildChatPlaytestCta.onPlaytest,
		onPublish = if p1.onOpenConfigurationPage == nil then nil else UseResult19,
		isPlaytestLoading = BuildChatPlaytestCta.isPlaytestLoading,
		isPlaytestDisabled = NoCanEdit1,
		showPushNotificationsUpsell = if BuildAppStorageKeyEngineFeature then UseStateResult8 and NoUseStateResult7 else NoUseStateResult7,
		isPushNotificationsRequestPending = UseStateResult5,
		shouldOpenPushNotificationsSettings = UseStateResult6,
		onNotifyMe = UseResult1,
		onOpenPushNotificationsSettings = UseResult2,
		onNotNow = UseResult3,
		showBuyMoreRobuxCard = UseCreatorCreditUpsellResult.showBuyMoreRobuxCard,
		buyMoreRobuxCardTitle = UseCreatorCreditUpsellResult.buyMoreRobuxCardTitle,
		buyMoreRobuxCardDescription = UseCreatorCreditUpsellResult.buyMoreRobuxCardDescription,
		buyMoreRobuxCardPrimaryActionText = UseCreatorCreditUpsellResult.buyMoreRobuxCardPrimaryActionText,
		onBuyMoreRobuxCardPrimaryAction = UseCreatorCreditUpsellResult.onBuyMoreRobuxCardPrimaryAction,
		buyMoreRobuxCardSecondaryActionText = UseCreatorCreditUpsellResult.buyMoreRobuxCardSecondaryActionText,
		onBuyMoreRobuxCardSecondaryAction = UseCreatorCreditUpsellResult.onBuyMoreRobuxCardSecondaryAction,
		adUpsellCards = UseAdUpsellChatViewModelModuleResult.adUpsellCards,
		adUpsellCongratsAnchorIndex = UseAdUpsellChatViewModelModuleResult.adUpsellCongratsAnchorIndex,
		adUpsellFreePromotionsRemaining = UseAdUpsellChatViewModelModuleResult.adUpsellFreePromotionsRemaining,
		isAdUpsellCreatePending = UseAdUpsellChatViewModelModuleResult.isAdUpsellCreatePending,
		isAdUpsellCreateDisabled = NoCanAdvertise,
		isAdCampaignSheetOpen = UseAdUpsellChatViewModelModuleResult.isAdCampaignSheetOpen,
		hasAdCampaignCreateError = UseAdUpsellChatViewModelModuleResult.hasAdCampaignCreateError,
		adCampaignCreateErrorKind = UseAdUpsellChatViewModelModuleResult.adCampaignCreateErrorKind,
		adCampaignAttemptedOption = if FFlagBuildAdsFundedNotCreatedError then UseAdUpsellChatViewModelModuleResult.adCampaignAttemptedOption else nil,
		adCampaignDurationDays = UseAdUpsellChatViewModelModuleResult.adCampaignDurationDays,
		adCampaignEstimatedPriceRobux = UseAdUpsellChatViewModelModuleResult.adCampaignEstimatedPriceRobux,
		adCampaignOffers = UseAdUpsellChatViewModelModuleResult.adCampaignOffers,
		adCampaignRunStartTimeMs = UseAdUpsellChatViewModelModuleResult.adCampaignRunStartTimeMs,
		adCampaignRunEndTimeMs = UseAdUpsellChatViewModelModuleResult.adCampaignRunEndTimeMs,
		isAdCampaignCreatedToastVisible = UseAdUpsellChatViewModelModuleResult.isAdCampaignCreatedToastVisible,
		onAdCampaignCreatedToastDismiss = UseAdUpsellChatViewModelModuleResult.onAdCampaignCreatedToastDismiss,
		onAdUpsellCreate = UseAdUpsellChatViewModelModuleResult.onAdUpsellCreate,
		onAdUpsellDismiss = UseAdUpsellChatViewModelModuleResult.onAdUpsellDismiss,
		onAdUpsellImpression = UseAdUpsellChatViewModelModuleResult.onAdUpsellImpression,
		onAdCampaignSheetClose = UseAdUpsellChatViewModelModuleResult.onAdCampaignSheetClose,
		onAdCampaignSheetCreate = UseAdUpsellChatViewModelModuleResult.onAdCampaignSheetCreate,
		isAgentAdCampaignSheetOpen = UseAgentAdCampaignChatViewModelModuleResult.isSheetOpen,
		isAgentAdCampaignCreatePending = UseAgentAdCampaignChatViewModelModuleResult.isCreatePending,
		hasAgentAdCampaignCreateError = UseAgentAdCampaignChatViewModelModuleResult.hasCreateError,
		agentAdCampaignCreateErrorKind = UseAgentAdCampaignChatViewModelModuleResult.createErrorKind,
		agentAdCampaignOffers = UseAgentAdCampaignChatViewModelModuleResult.campaignOffers,
		agentAdCampaignRunStartTimeMs = UseAgentAdCampaignChatViewModelModuleResult.runStartTimeMs,
		onAgentAdCampaignOfferSelected = UseAgentAdCampaignChatViewModelModuleResult.onOfferSelected,
		getAgentAdCampaignCardState = UseAgentAdCampaignChatViewModelModuleResult.getCardState,
		isAgentAdCampaignCreateDisabled = if NoCanAdvertise then config2.isCreateDisabled else UseAgentAdCampaignChatViewModelModuleResult.isCreateDisabled,
		agentAdCampaignAttemptedOption = UseAgentAdCampaignChatViewModelModuleResult.attemptedOption,
		onAgentAdCampaignActive = if NoCanAdvertise then nil else UseResult17,
		onAgentAdCampaignSheetClose = UseAgentAdCampaignChatViewModelModuleResult.onSheetClose,
		onAgentAdCampaignSheetCreate = UseAgentAdCampaignChatViewModelModuleResult.onSheetCreate,
		isAdUpsellVisible = p1.isFocused ~= false,
		isChatEmpty = IsChatEmpty,
		isEmptyStateBottomAligned = if FFlagBuildExperienceCompactEmptyStateModule then v1 else nil,
		chatCarouselCards = Cards,
		onChatCarouselSetComposerText = UseResult9,
		onChatCarouselSelectedIndexChanged = OnSelectedIndexChanged,
		isHistoryLoading = UseChatSessionCoreModuleResult.isHistoryLoading or v2,
		isNewBuildUser = if FFlagBuildExperienceFTUXLandingCardModule then UseIsNewBuildUserModule() else nil,
		isNewGameTarget = IsIsNewGameTarget,
		hasPublishedTurn = UseChatSessionCoreModuleResult.hasPublishedTurn,
		hasPublishedVersion = UseUniverseSummaryResult ~= nil and UseUniverseSummaryResult.isActive,
		hasPublishAttention = UseSuggestedContentRatingAttentionModuleResult,
		hasTaskGroups = HasTaskGroups,
		taskState = SubagentTaskState,
		scrollingFrameRef = UseChatSessionCoreModuleResult.setScrollingFrame,
		anchorScrollToInstance = UseChatSessionCoreModuleResult.anchorScrollToInstance,
		onChatViewportChanged = UseResult6,
		isChatScrollable = UseStateResult1,
		modelPicker = UseBuildModelSelectionModuleResult,
		composerText = UseChatSessionCoreModuleResult.composerText,
		composerErrorText = UseChatSessionCoreModuleResult.composerErrorText,
		onComposerChanged = OnComposerChanged,
		ftuxGuidanceText = UsePromptChipViewModelResult.guidanceText,
		isFtuxSendGated = if FFlagBuildExperienceFTUXChipSendGuidanceModule then IsSendGated else nil,
		promptChips = PromptChips,
		isPromptChipsLoading = IsPromptChipsLoading,
		onPromptChipActivated = OnPromptChipActivated,
		onPromptChipExhausted = OnPromptChipExhausted,
		getDictationTelemetryGranularity = UseDictationTelemetryGranularityModuleResult,
		isDictationSurfaceVisible = if FFlagBuildExperienceComposerDictationModule then p1.isDictationSurfaceVisible ~= false else nil,
		composerImages = UseChatSessionCoreModuleResult.composerImages,
		onComposerImagesChanged = UseChatSessionCoreModuleResult.setComposerImages,
		onRetryComposerImage = UseChatSessionCoreModuleResult.retryComposerImage,
		composerResourceAttachments = UseChatSessionCoreModuleResult.composerResourceAttachments,
		onAddComposerPastedText = if FFlagBuildChatPasteAsAttachmentModule then UseChatSessionCoreModuleResult.addComposerPastedText else nil,
		onAddComposerPickedTextFiles = if FFlagBuildChatAttachTextFilesModule then UseChatSessionCoreModuleResult.addComposerPickedTextFiles else nil,
		onAddComposerPickedImages = if FFlagBuildChatAttachPhotosModule then UseChatSessionCoreModuleResult.addComposerPickedImages else nil,
		onRemoveComposerResourceAttachment = UseChatSessionCoreModuleResult.removeComposerResourceAttachmentAtIndex,
		isComposerSendBlocked = UseChatSessionCoreModuleResult.isComposerSendBlocked,
		textBoxRef = UseChatSessionCoreModuleResult.textBoxRef,
		isAssistantResponding = UseChatSessionCoreModuleResult.isAssistantResponding,
		canStopAssistantResponse = UseChatSessionCoreModuleResult.canStopAssistantResponse,
		canSendWhileResponding = UseChatSessionCoreModuleResult.canSendWhileResponding,
		isChatReadOnly = NoCanEditOnBuild,
		chatPermissions = ChatPermissions,
		onSend = if Tbl == nil then UseResult12 else function()
			-- upvalues: FFlagBuildExperienceFTUXChipSendGuidanceModule (upval), UsePromptChipViewModelResult (copy), Tbl (ref)
			return (not FFlagBuildExperienceFTUXChipSendGuidanceModule or not UsePromptChipViewModelResult.isSendGatedNow()) and Tbl.onSend()
		end,
		onStop = UseChatSessionCoreModuleResult.stopAssistantResponse,
		promptQueue = Tbl,
		statusChipGap = UseTokensResult.Gap.Small,
		paddingBottom = UseTokensResult.Padding.Small + Largest
	}
end