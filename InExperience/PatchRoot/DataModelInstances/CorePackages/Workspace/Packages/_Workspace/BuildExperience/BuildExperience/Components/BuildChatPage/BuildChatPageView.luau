-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 26.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperienceCompactEmptyStateModule = require(BuildExperience.Flags.FFlagBuildExperienceCompactEmptyState)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildExperienceFTUXChipSendGuidanceModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildExperienceFTUXChipComposerPlaceholderModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipComposerPlaceholder)
local FFlagBuildEnableFTUXChipsModule = require(BuildExperience.Flags.FFlagBuildEnableFTUXChips)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local FFlagBuildAdUpsellModule = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildAdUpsellPinnedModule = require(BuildExperience.Flags.FFlagBuildAdUpsellPinned)
local FFlagBuildExperienceFTUXLandingCardModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXLandingCard)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildAdsManagerUniverseUrlModule = require(BuildExperience.Flags.FFlagBuildAdsManagerUniverseUrl)
local FFlagBuildAgentAdCampaignCardModule = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildChatHideNewGameHeaderModule = require(BuildExperience.Flags.FFlagBuildChatHideNewGameHeader)
local ChatConstantsModule = require(BuildExperience.Chat.chatConstants)
local ChatPermissionsContextModule = require(BuildExperience.Chat.ChatPermissionsContext)
local ChatScrollAnchorContextModule = require(BuildExperience.Chat.ChatScrollAnchorContext)
local _ = require(BuildExperience.Chat.chatTypes)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local ChatCardEmphasisPositionProviderModule = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisPositionProvider)
local BuildEmptyStateModule = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local BuildChatCarouselModule = require(BuildExperience.Components.BuildChatCarousel.BuildChatCarousel)
local _ = require(BuildExperience.Components.BuildChatCarousel.BuildChatCarouselTypes)
local FFlagBuildChatCardCarouselModule = require(BuildExperience.Flags.FFlagBuildChatCardCarousel)
local IsEnabled = CreatorAgentChatModule.experimentOverride.isEnabled()
local AgentSpecDebugSheetModule = if IsEnabled then require(BuildExperience.Components.AgentSpecDebug.AgentSpecDebugSheet) else nil
local BuildOverflowMenuButtonModule = require(BuildExperience.Components.BuildPillMenu.BuildOverflowMenuButton)
local PlayButtonModule = require(BuildExperience.Components.PlayButton.PlayButton)
local BuyMoreRobuxCardModule = require(BuildExperience.Components.Chat.BuyMoreRobuxCard)
local ChatActionsModule = require(BuildExperience.Components.Chat.ChatActions)
local ChatMessageListModule = require(BuildExperience.Components.Chat.ChatMessageList)
local AnswerFormContainerModule = require(BuildExperience.Components.AnswerForm.AnswerFormContainer)
local PushNotificationsUpsellCardModule = require(BuildExperience.Components.Chat.PushNotificationsUpsellCard)
local AdUpsellMilestoneContainerModule = if FFlagBuildAdUpsellModule then require(BuildExperience.Components.Ads.AdUpsellMilestone.AdUpsellMilestoneContainer) else nil
local CreateAdCampaignSheetContainerModule = if FFlagBuildAdUpsellModule then require(BuildExperience.Components.Ads.CreateAdCampaignSheet.CreateAdCampaignSheetContainer) else nil
local AdCampaignCreatedToastModule = if FFlagBuildAdUpsellModule then require(BuildExperience.Components.Ads.AdCampaignCreatedToast) else nil
local ChatSessionTelemetryGranularityContextModule = if FFlagBuildChatAttachmentTelemetryModule then require(BuildExperience.Chat.ChatSessionTelemetryGranularityContext) else nil
local _ = require(BuildExperience.Stores.GetBuildOverflowMenuStore)
local _ = require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildAdsFundedNotCreatedError = require(Parent.SharedFlags).FFlagBuildAdsFundedNotCreatedError
local _ = require(BuildExperience.Chat.useChatSessionCore)
local FFlagEnableBuildAdPromotionModule = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildExperienceChatAccordionScrollAnchorModule = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local _ = require(BuildExperience.useGamePermissions)
local _ = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local UseScrollPerformanceTrackerModule = require(BuildExperience.Telemetry.useScrollPerformanceTracker)
local FFlagBuildExperienceAdsAndRobuxTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local Divider = FoundationModule.Divider
local IconButton = FoundationModule.IconButton
local ScrollView = FoundationModule.ScrollView
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local IconVariant = FoundationModule.Enums.IconVariant
local InputSize = FoundationModule.Enums.InputSize
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function groupAdUpsellCardsByAnchorIndex(AdUpsellCards)
	local T = {}
	
	for _, AdUpsellCard in AdUpsellCards do
		if AdUpsellCard.anchorIndex ~= nil then
			local List = T[AdUpsellCard.anchorIndex] or {}
			table.insert(List, AdUpsellCard)
			T[AdUpsellCard.anchorIndex] = List
		end
	end
	return T
end

local function renderAdUpsells(p1, Tbl, ScrollingFrameRef, CongratsText)
	-- upvalues: FFlagBuildAdUpsellModule (copy), FFlagBuildAdUpsellPinnedModule (copy), ReactModule (copy), Text (copy), ChatConstantsModule (copy), groupAdUpsellCardsByAnchorIndex (copy), AdUpsellMilestoneContainerModule (copy), FFlagBuildAgentAdCampaignCardModule (copy), ChatCardEmphasisPositionProviderModule (copy), View (copy)
	local Copy = table.clone(Tbl)
	
	if FFlagBuildAdUpsellModule and FFlagBuildAdUpsellPinnedModule and p1.adUpsellCongratsAnchorIndex ~= nil then
		Copy.AdUpsellCongrats = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
			testId = "AdUpsellCongrats",
			LayoutOrder = p1.adUpsellCongratsAnchorIndex * ChatConstantsModule.MESSAGE_LAYOUT_ORDER_STRIDE + 1,
			Text = CongratsText
		})
	end
	if FFlagBuildAdUpsellModule and not FFlagBuildAdUpsellPinnedModule then
		for i, Value in groupAdUpsellCardsByAnchorIndex(p1.adUpsellCards) do
			local Elements1 = {}
			local List = {}
			
			for _, Value1 in Value do
				table.insert(List, Value1.id)
				Elements1[Value1.id] = ReactModule.createElement(AdUpsellMilestoneContainerModule, {
					anchorId = Value1.id,
					order = Value1.order,
					isImpressed = Value1.isImpressed,
					congratsText = CongratsText,
					freePromotionsRemaining = if FFlagBuildAgentAdCampaignCardModule then p1.adUpsellFreePromotionsRemaining else nil,
					isCreatePending = p1.isAdUpsellCreatePending,
					isCreateDisabled = p1.isAdUpsellCreateDisabled,
					isPageVisible = p1.isAdUpsellVisible,
					onCreate = p1.onAdUpsellCreate,
					onDismiss = p1.onAdUpsellDismiss,
					onImpression = p1.onAdUpsellImpression,
					scrollingFrameRef = ScrollingFrameRef
				})
				Elements1[Value1.id] = ReactModule.createElement(ChatCardEmphasisPositionProviderModule, {
					messageOrder = i * ChatConstantsModule.MESSAGE_LAYOUT_ORDER_STRIDE + 1,
					segmentOrder = Value1.order
				}, Elements1[Value1.id])
			end
			Copy[`AdUpsellGroup:{table.concat(List, "|")}`] = ReactModule.createElement(View, {
				tag = "col gap-medium size-full-0 auto-y",
				LayoutOrder = i * ChatConstantsModule.MESSAGE_LAYOUT_ORDER_STRIDE + 1,
				testId = `AdUpsellGroup.{i}`
			}, Elements1)
		end
	end
	local Elements = {}
	
	if FFlagBuildAdUpsellModule and FFlagBuildAdUpsellPinnedModule then
		for _, AdUpsellCard in p1.adUpsellCards do
			Elements[AdUpsellCard.id] = ReactModule.createElement(AdUpsellMilestoneContainerModule, {
				anchorId = AdUpsellCard.id,
				order = AdUpsellCard.order,
				isImpressed = AdUpsellCard.isImpressed,
				freePromotionsRemaining = if FFlagBuildAgentAdCampaignCardModule then p1.adUpsellFreePromotionsRemaining else nil,
				isCreatePending = p1.isAdUpsellCreatePending,
				isCreateDisabled = p1.isAdUpsellCreateDisabled,
				isPageVisible = p1.isAdUpsellVisible,
				onCreate = p1.onAdUpsellCreate,
				onDismiss = p1.onAdUpsellDismiss,
				onImpression = p1.onAdUpsellImpression
			})
		end
	end
	return Copy, Elements
end

return function(p2)
	-- upvalues: IsEnabled (copy), ReactModule (copy), UseLocalizationFunction (copy), FFlagBuildExperienceFTUXChipComposerPlaceholderModule (copy), FFlagBuildEnableFTUXChipsModule (copy), LocalizationStringsModule (copy), FFlagBuildAdUpsellModule (copy), UseTokensFunction (copy), UseScrollPerformanceTrackerModule (copy), FFlagBuildChatCardCarouselModule (copy), BuildChatCarouselModule (copy), ChatMessageListModule (copy), BuildEmptyStateModule (copy), FFlagBuildExperienceCompactEmptyStateModule (copy), FFlagBuildExperienceFTUXLandingCardModule (copy), FFlagBuildAgentAdCampaignCardModule (copy), FFlagBuildChatHideNewGameHeaderModule (copy), ChatConstantsModule (copy), PushNotificationsUpsellCardModule (copy), renderAdUpsells (copy), AnswerFormContainerModule (copy), FFlagBuildExperienceChatAccordionScrollAnchorModule (copy), ChatScrollAnchorContextModule (copy), FFlagBuildCheckGamePermissionsModule (copy), ChatPermissionsContextModule (copy), View (copy), FFlagBuildAdUpsellPinnedModule (copy), BuyMoreRobuxCardModule (copy), ChatActionsModule (copy), FFlagBuildExperienceModelPickerModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), FFlagBuildExperienceComposerDictationModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildChatAttachPhotosModule (copy), FFlagBuildExperienceLibrary (copy), IconButton (copy), IconName (copy), InputSize (copy), ButtonVariant (copy), Text (copy), PlayButtonModule (copy), IconVariant (copy), BuildOverflowMenuButtonModule (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), FFlagEnableBuildAdPromotionModule (copy), Divider (copy), ScrollView (copy), AgentSpecDebugSheetModule (copy), CreateAdCampaignSheetContainerModule (copy), FFlagBuildAdsManagerUniverseUrlModule (copy), FFlagBuildExperienceAdsAndRobuxTelemetryModule (copy), FFlagBuildAdsFundedNotCreatedError (copy), AdCampaignCreatedToastModule (copy), ChatSessionTelemetryGranularityContextModule (copy)
	local HasAnswerForm = p2.answerForm ~= nil
	local Enabled = false
	local Callback = nil
	
	if IsEnabled then
		Enabled, Callback = ReactModule.useState(false)
	end
	local UseLocalizationResult = UseLocalizationFunction({
		composerPlaceholder = if FFlagBuildExperienceFTUXChipComposerPlaceholderModule and FFlagBuildEnableFTUXChipsModule and (#p2.promptChips > 0 or p2.isPromptChipsLoading) then LocalizationStringsModule.CHAT_COMPOSER_PLACEHOLDER_ALT else LocalizationStringsModule.CHAT_COMPOSER_PLACEHOLDER,
		adUpsellCongrats = if FFlagBuildAdUpsellModule then if p2.adUpsellFreePromotionsRemaining == 1 then LocalizationStringsModule.AD_UPSELL_CONGRATS_SINGULAR else {
			LocalizationStringsModule.AD_UPSELL_CONGRATS,
			promotionCount = p2.adUpsellFreePromotionsRemaining
		} else nil,
		adCampaignCreated = if FFlagBuildAdUpsellModule then LocalizationStringsModule.ADS_STATS_CREATE_SUCCESS else nil,
		adCampaignCreatedView = if FFlagBuildAdUpsellModule then LocalizationStringsModule.AD_CAMPAIGN_CARD_VIEW else nil
	})
	local UseTokensResult = UseTokensFunction()
	local UseRefResult = ReactModule.useRef(nil)
	UseScrollPerformanceTrackerModule("LuaApp_Build_Chat_Scroll", UseRefResult)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), p2 (copy)
		UseRefResult.current = Current
		p2.scrollingFrameRef(Current)
	end, { p2.scrollingFrameRef })
	local Element = if FFlagBuildChatCardCarouselModule and p2.chatCarouselCards and p2.onChatCarouselSetComposerText then ReactModule.createElement(BuildChatCarouselModule, {
		cards = p2.chatCarouselCards,
		setComposerText = p2.onChatCarouselSetComposerText,
		onSelectedIndexChanged = p2.onChatCarouselSelectedIndexChanged
	}) else nil
	local ChatMessageListModuleResult = ChatMessageListModule({
		isPageVisible = p2.isAdUpsellVisible,
		scrollingFrameRef = UseRefResult,
		isAgentAdCampaignCreateDisabled = p2.isAgentAdCampaignCreateDisabled,
		messages = p2.messages,
		clockBinding = p2.clockBinding,
		localToolActions = p2.localToolActions,
		emptyState = if HasAnswerForm then nil elseif Element == nil then ReactModule.createElement(BuildEmptyStateModule, if FFlagBuildExperienceCompactEmptyStateModule then {
			isNewBuildUser = if FFlagBuildExperienceFTUXLandingCardModule then p2.isNewBuildUser else nil,
			isCompact = p2.isEmptyStateBottomAligned
		} elseif FFlagBuildExperienceFTUXLandingCardModule then { isNewBuildUser = p2.isNewBuildUser } else nil) else Element,
		isEmptyStateUnpadded = if FFlagBuildChatCardCarouselModule then Element ~= nil else nil,
		isEmptyStateBottomAligned = p2.isEmptyStateBottomAligned,
		isHistoryLoading = p2.isHistoryLoading,
		onPlaytest = p2.onPlaytest,
		onPublish = p2.onPublish,
		isPlaytestLoading = p2.isPlaytestLoading,
		onAgentAdCampaignOfferSelected = if FFlagBuildAgentAdCampaignCardModule then p2.onAgentAdCampaignOfferSelected else nil,
		getAgentAdCampaignCardState = if FFlagBuildAgentAdCampaignCardModule then p2.getAgentAdCampaignCardState else nil,
		onAgentAdCampaignActive = if FFlagBuildAgentAdCampaignCardModule then p2.onAgentAdCampaignActive else nil
	})
	local Flag = false
	
	for _, Message in p2.messages do
		if Message.kind == "user_message" then
			Flag = true
			break
		end
	end
	local NoFlag: boolean = FFlagBuildChatHideNewGameHeaderModule and (p2.isNewGameTarget and not Flag)
	local MessageLayoutOrderStride = ChatConstantsModule.MESSAGE_LAYOUT_ORDER_STRIDE
	
	if p2.showPushNotificationsUpsell and Flag and p2.isAssistantResponding then
		ChatMessageListModuleResult.PushNotificationsUpsell = ReactModule.createElement(PushNotificationsUpsellCardModule, {
			LayoutOrder = (#p2.messages + 1) * MessageLayoutOrderStride,
			isRequestPending = p2.isPushNotificationsRequestPending,
			shouldOpenSettings = p2.shouldOpenPushNotificationsSettings,
			onNotifyMe = p2.onNotifyMe,
			onOpenSettings = p2.onOpenPushNotificationsSettings,
			onNotNow = p2.onNotNow
		})
	end
	local RenderAdUpsellsResult, RenderAdUpsellsResult2 = renderAdUpsells(p2, ChatMessageListModuleResult, UseRefResult, UseLocalizationResult.adUpsellCongrats)
	
	if HasAnswerForm then
		RenderAdUpsellsResult.AnswerForm = ReactModule.createElement(AnswerFormContainerModule, {
			LayoutOrder = (#p2.messages + 2) * ChatConstantsModule.MESSAGE_LAYOUT_ORDER_STRIDE,
			state = p2.answerForm,
			actions = p2.localToolActions,
			onSubmitText = p2.onSubmitAnswerText,
			onStop = p2.onStop,
			errorText = p2.composerErrorText,
			isReadOnly = p2.isChatReadOnly
		})
	end
	if FFlagBuildExperienceChatAccordionScrollAnchorModule then
		RenderAdUpsellsResult = {
			ScrollAnchor = ReactModule.createElement(ChatScrollAnchorContextModule.Provider, { value = p2.anchorScrollToInstance }, RenderAdUpsellsResult)
		}
	end
	if FFlagBuildCheckGamePermissionsModule then
		RenderAdUpsellsResult = {
			Permissions = ReactModule.createElement(ChatPermissionsContextModule.Provider, { value = p2.chatPermissions }, RenderAdUpsellsResult)
		}
	end
	local Element1 = ReactModule.createElement(View, {
		testId = "BuildChatPage.ActionBody",
		tag = {
			["composition-content-body size-full-0 auto-y"] = true,
			["col gap-medium"] = p2.showBuyMoreRobuxCard or FFlagBuildAdUpsellPinnedModule and #p2.adUpsellCards > 0
		}
	}, {
		BuyMoreRobux = if p2.showBuyMoreRobuxCard then ReactModule.createElement(BuyMoreRobuxCardModule, {
			LayoutOrder = 1,
			title = p2.buyMoreRobuxCardTitle,
			description = p2.buyMoreRobuxCardDescription,
			primaryActionText = p2.buyMoreRobuxCardPrimaryActionText,
			onPrimaryAction = p2.onBuyMoreRobuxCardPrimaryAction,
			secondaryActionText = p2.buyMoreRobuxCardSecondaryActionText,
			onSecondaryAction = p2.onBuyMoreRobuxCardSecondaryAction
		}) else nil,
		AdUpsells = if FFlagBuildAdUpsellModule and FFlagBuildAdUpsellPinnedModule and #p2.adUpsellCards > 0 then ReactModule.createElement(View, {
			tag = "col gap-medium size-full-0 auto-y",
			testId = "BuildChatPage.AdUpsells",
			LayoutOrder = if p2.showBuyMoreRobuxCard then 2 else 1
		}, RenderAdUpsellsResult2) else nil,
		Footer = if HasAnswerForm then nil else ReactModule.createElement(ChatActionsModule, {
			LayoutOrder = if p2.showBuyMoreRobuxCard then if FFlagBuildAdUpsellPinnedModule and #p2.adUpsellCards > 0 then 3 else 2 elseif FFlagBuildAdUpsellPinnedModule and #p2.adUpsellCards > 0 then 2 else nil,
			modelPicker = if FFlagBuildExperienceModelPickerModule then p2.modelPicker else nil,
			composerText = p2.composerText,
			composerErrorText = p2.composerErrorText,
			onComposerChanged = p2.onComposerChanged,
			ftuxGuidanceText = if FFlagBuildExperienceFTUXChipSendGuidanceModule then p2.ftuxGuidanceText else nil,
			isFtuxSendGated = if FFlagBuildExperienceFTUXChipSendGuidanceModule then p2.isFtuxSendGated else nil,
			promptChips = p2.promptChips,
			isPromptChipsLoading = p2.isPromptChipsLoading,
			onPromptChipActivated = p2.onPromptChipActivated,
			onPromptChipExhausted = p2.onPromptChipExhausted,
			dictationSurface = if FFlagBuildExperienceComposerDictationModule or FFlagBuildChatAttachmentTelemetryModule then "build_chat_page" else nil,
			getDictationTelemetryGranularity = p2.getDictationTelemetryGranularity,
			isDictationSurfaceVisible = p2.isDictationSurfaceVisible,
			images = p2.composerImages,
			onImagesChanged = p2.onComposerImagesChanged,
			onRetryImage = p2.onRetryComposerImage,
			isSendBlocked = p2.isComposerSendBlocked,
			resourceAttachments = p2.composerResourceAttachments,
			onAddPastedText = if FFlagBuildChatPasteAsAttachmentModule then p2.onAddComposerPastedText else nil,
			onAddPickedTextFiles = if FFlagBuildChatAttachTextFilesModule then p2.onAddComposerPickedTextFiles else nil,
			onAddPickedImages = if FFlagBuildChatAttachPhotosModule then p2.onAddComposerPickedImages else nil,
			onRemoveResourceAttachment = p2.onRemoveComposerResourceAttachment,
			placeholder = UseLocalizationResult.composerPlaceholder,
			textBoxRef = p2.textBoxRef,
			isAssistantResponding = p2.isAssistantResponding,
			canStopAssistantResponse = p2.canStopAssistantResponse,
			canSendWhileResponding = p2.canSendWhileResponding,
			isReadOnly = p2.isChatReadOnly,
			onSend = p2.onSend,
			onStop = p2.onStop,
			promptQueue = p2.promptQueue
		})
	})
	local Element11 = ReactModule.createElement(View, {
		tag = "col align-x-center size-full bg-surface-0",
		onAbsolutePositionChanged = p2.onPageMetricsChanged,
		onAbsoluteSizeChanged = p2.onPageMetricsChanged,
		padding = { bottom = UDim.new(0, p2.paddingBottom) }
	}, {
		Header = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "col align-x-center size-full-0 auto-y bg-surface-0"
		}, {
			HeaderBar = ReactModule.createElement(View, {
				LayoutOrder = 1,
				tag = "composition-content-header row align-y-center gap-small size-full-0 auto-y padding-y-medium",
				testId = "BuildChatPage.HeaderBar"
			}, {
				Library = if FFlagBuildExperienceLibrary and not NoFlag then ReactModule.createElement(IconButton, {
					LayoutOrder = 5,
					isCircular = true,
					testId = "BuildChatPage.LibraryButton",
					icon = IconName.SquaresGridPlus,
					isDisabled = p2.isLibraryDisabled,
					onActivated = p2.onOpenLibrary,
					size = InputSize.Large,
					variant = ButtonVariant.Utility
				}) else nil,
				Back = ReactModule.createElement(IconButton, {
					LayoutOrder = 1,
					isCircular = true,
					testId = "BuildChatPage.BackButton",
					icon = IconName.ChevronLargeLeft,
					onActivated = p2.onClose,
					size = InputSize.Large
				}),
				Title = if NoFlag then nil else ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = "fill text-heading-small text-align-x-left text-truncate-split content-emphasis",
					Text = if p2.isNewGameTarget then ChatConstantsModule.BUILD_CHAT_PAGE_TITLE else p2.target.experienceName
				}),
				Play = if NoFlag then nil else ReactModule.createElement(PlayButtonModule, {
					LayoutOrder = 3,
					isActive = true,
					activeIcon = IconName.PlaySmall,
					inActiveIcon = IconName.PlaySmall,
					isDisabled = p2.isNewGameTarget and not p2.hasPublishedTurn,
					isUnavailable = p2.isPlaytestDisabled,
					onActivated = p2.onPlayActivated,
					variant = ButtonVariant.Utility
				}),
				AgentSpec = if IsEnabled and not NoFlag and (not FFlagBuildExperienceModelPickerModule or p2.modelPicker == nil) then ReactModule.createElement(IconButton, {
					LayoutOrder = 5,
					isCircular = true,
					testId = "BuildChatPage.AgentSpecButton",
					icon = {
						name = IconName.LabBeaker,
						variant = if p2.agentSpecVersion == nil then IconVariant.Regular else IconVariant.Filled
					},
					onActivated = function()
						-- upvalues: Callback (ref)
						Callback(true)
					end,
					size = InputSize.Large,
					variant = ButtonVariant.Utility
				}) else nil,
				Overflow = if NoFlag then nil else ReactModule.createElement(BuildOverflowMenuButtonModule, {
					layoutOrder = 6,
					isDisabled = false,
					icon = IconName.ThreeDotsHorizontal,
					hasPublishedTurn = p2.hasPublishedTurn,
					hasPublishedVersion = p2.hasPublishedVersion,
					hasPublishAttention = if FFlagBuildExperienceSuggestedContentRatingModule then p2.hasPublishAttention else nil,
					target = {
						universeId = p2.target.universeId,
						placeId = p2.target.placeId,
						sessionId = p2.target.sessionId,
						isNewGameTarget = p2.isNewGameTarget
					},
					store = p2.buildOverflowMenuStore,
					onAction = p2.onOverflowMenuAction,
					onOpenCreatorCreditPage = p2.onOpenCreatorCreditPage,
					onOpenGetUsersPage = p2.onOpenGetUsersPage,
					isUniversePublic = if FFlagEnableBuildAdPromotionModule then p2.isUniversePublic else nil
				})
			}),
			Divider = ReactModule.createElement(Divider, {
				LayoutOrder = 3,
				testId = "BuildChatPage.HeaderDivider",
				Visible = p2.isChatScrollable
			})
		}),
		Messages = ReactModule.createElement(ScrollView, {
			LayoutOrder = 2,
			scrollingFrameRef = UseResult,
			onAbsoluteCanvasSizeChanged = p2.onChatViewportChanged,
			onAbsoluteWindowSizeChanged = p2.onChatViewportChanged,
			tag = {
				["composition-layout-detail"] = true,
				["fill size-full-0"] = true
			},
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.new(1, 0, 0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y
			}
		}, {
			MessageColumn = ReactModule.createElement(View, {
				testId = "BuildChatPage.MessageBody",
				layout = {
					FillDirection = Enum.FillDirection.Vertical,
					Padding = UDim.new(0, UseTokensResult.Size.Size_800)
				},
				tag = {
					["composition-content-body"] = true,
					["size-full"] = p2.isChatEmpty and not HasAnswerForm,
					["size-full-0 auto-y padding-y-large"] = not p2.isChatEmpty or HasAnswerForm
				}
			}, RenderAdUpsellsResult)
		}),
		AgentSpecSheet = if IsEnabled and Enabled then ReactModule.createElement(AgentSpecDebugSheetModule, {
			specVersion = p2.agentSpecVersion,
			onSave = p2.setAgentSpecVersion,
			onClose = function()
				-- upvalues: Callback (ref)
				Callback(false)
			end
		}) else nil,
		Actions = ReactModule.createElement(View, {
			LayoutOrder = 3,
			testId = "BuildChatPage.ActionLayout",
			tag = {
				["composition-layout-detail"] = true,
				["size-full-0 auto-y"] = true
			}
		}, { ActionBody = Element1 }),
		AdCampaignSheet = if FFlagBuildAdUpsellModule and p2.isAdUpsellVisible then ReactModule.createElement(CreateAdCampaignSheetContainerModule, {
			waitForCreateResult = true,
			useLocalRunDates = true,
			universeId = if FFlagBuildAdsManagerUniverseUrlModule or FFlagBuildExperienceAdsAndRobuxTelemetryModule then p2.target.universeId else nil,
			isOpen = p2.isAdCampaignSheetOpen,
			onClose = p2.onAdCampaignSheetClose,
			onCreate = p2.onAdCampaignSheetCreate,
			isCreatePending = p2.isAdUpsellCreatePending,
			hasCreateError = p2.hasAdCampaignCreateError,
			createErrorKind = p2.adCampaignCreateErrorKind,
			attemptedOption = if FFlagBuildAdsFundedNotCreatedError then p2.adCampaignAttemptedOption else nil,
			campaignDurationDays = p2.adCampaignDurationDays,
			estimatedPriceRobux = p2.adCampaignEstimatedPriceRobux,
			campaignOffers = p2.adCampaignOffers,
			runStartTimeMs = p2.adCampaignRunStartTimeMs,
			runEndTimeMs = p2.adCampaignRunEndTimeMs
		}) else nil,
		AgentAdCampaignSheet = if FFlagBuildAgentAdCampaignCardModule then ReactModule.createElement(CreateAdCampaignSheetContainerModule, {
			waitForCreateResult = true,
			useLocalRunDates = true,
			universeId = if FFlagBuildAdsManagerUniverseUrlModule or FFlagBuildExperienceAdsAndRobuxTelemetryModule then p2.target.universeId else nil,
			isOpen = p2.isAgentAdCampaignSheetOpen,
			onClose = p2.onAgentAdCampaignSheetClose,
			onCreate = p2.onAgentAdCampaignSheetCreate,
			isCreatePending = p2.isAgentAdCampaignCreatePending,
			hasCreateError = p2.hasAgentAdCampaignCreateError,
			createErrorKind = p2.agentAdCampaignCreateErrorKind,
			campaignOffers = p2.agentAdCampaignOffers,
			attemptedOption = p2.agentAdCampaignAttemptedOption,
			runStartTimeMs = p2.agentAdCampaignRunStartTimeMs
		}) else nil,
		AdCampaignCreatedToast = if FFlagBuildAdUpsellModule and p2.isAdCampaignCreatedToastVisible and p2.isAdUpsellVisible then ReactModule.createElement(AdCampaignCreatedToastModule, {
			testId = "AdCampaignCreatedToast",
			actionText = if p2.onOpenGetUsersPage == nil then nil else UseLocalizationResult.adCampaignCreatedView,
			onActionActivated = if FFlagBuildExperienceAdsAndRobuxTelemetryModule then p2.onAdCampaignCreatedToastView else p2.onOpenGetUsersPage,
			onClose = p2.onAdCampaignCreatedToastDismiss,
			title = UseLocalizationResult.adCampaignCreated
		}) else nil
	})
	
	return if FFlagBuildChatAttachmentTelemetryModule and p2.getDictationTelemetryGranularity ~= nil then ReactModule.createElement(ChatSessionTelemetryGranularityContextModule.Provider, { value = p2.getDictationTelemetryGranularity }, Element11) else Element11
end