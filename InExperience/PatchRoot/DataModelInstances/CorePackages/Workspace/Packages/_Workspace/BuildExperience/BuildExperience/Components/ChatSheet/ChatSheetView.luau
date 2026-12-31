local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachPhotosModule = require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FoundationModule = require(Parent.Foundation)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local ReactModule = require(Parent.React)
local _ = require(Parent.ReactFocusNavigation)
local ReactUtilsModule = require(Parent.ReactUtils)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local BuildEmptyStateModule = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local BuildUIChatHostProviderModule = require(BuildExperience.Chat.BuildUIChatHostProvider)
local BuildPillMenuPortalModule = require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPortal)
local BuyMoreRobuxCardModule = require(BuildExperience.Components.Chat.BuyMoreRobuxCard)
local _ = require(script.Parent.useChatSheetFundingRecovery)
local BuildPillMenuPageHostModule = require(BuildExperience.Components.BuildPillMenu.BuildPillMenuPageHost)
local ChatActionsModule = require(BuildExperience.Components.Chat.ChatActions)
local _ = require(BuildExperience.Components.Chat.createComposerDictationTelemetry)
local ChatCardEmphasisProviderModule = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisProvider)
local ChatMessageListModule = require(BuildExperience.Components.Chat.ChatMessageList)
local ChatPermissionsContextModule = require(BuildExperience.Chat.ChatPermissionsContext)
local ChatScrollAnchorContextModule = require(BuildExperience.Chat.ChatScrollAnchorContext)
local _ = require(BuildExperience.Chat.chatTypes)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local ChatConstantsModule = require(BuildExperience.Chat.chatConstants)
local FFlagBuildExperienceFTUXLandingCardModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXLandingCard)
local AnswerFormContainerModule = require(BuildExperience.Components.AnswerForm.AnswerFormContainer)
local _ = require(BuildExperience.Chat.useChatSessionCore)
local FFlagBuildExperienceMonetizationNativeUIModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local ChatSessionTelemetryGranularityContextModule = if FFlagBuildChatAttachmentTelemetryModule then require(BuildExperience.Chat.ChatSessionTelemetryGranularityContext) else nil
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local FFlagBuildExperienceInGameShell = require(Parent.SharedFlags).FFlagBuildExperienceInGameShell
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceChatAccordionScrollAnchorModule = require(BuildExperience.Flags.FFlagBuildExperienceChatAccordionScrollAnchor)
local FFlagBuildCheckGamePermissionsModule = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule = require(BuildExperience.Flags.FFlagBuildChatSheetComposerOnlyBeforeFirstPrompt)
local _ = require(BuildExperience.useGamePermissions)
local Sheet = FoundationModule.Sheet
local UseScrollPerformanceTrackerModule = require(BuildExperience.Telemetry.useScrollPerformanceTracker)
local DialogSize = FoundationModule.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local View = FoundationModule.View
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local UseTokensFunction = FoundationModule.Hooks.useTokens
local EventMap = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function _(p1)
	return if p1.showsOnlyComposer then nil else p1.snapPoints
end

local _ = function(p1): boolean
	return not p1.showsOnlyComposer
end

local function ChatSheetContent(p1)
	-- upvalues: ReactModule (copy), FFlagBuildExperienceLibrary (copy), UseScrollPerformanceTrackerModule (copy), FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local v1 = nil
	local Callback = nil
	
	if FFlagBuildExperienceLibrary then
		v1, Callback = ReactModule.useState(nil)
	end
	UseScrollPerformanceTrackerModule("LuaApp_Build_Chat_Scroll", UseRefResult)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), Callback (ref), p1 (copy)
		UseRefResult.current = Current
		
		if Callback ~= nil then
			Callback(Current)
		end
		p1.setScrollingFrame(Current)
	end, { p1.setScrollingFrame, Callback })
	
	if FFlagBuildExperienceLibrary then
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), v1 (ref)
			if p1.onFramesChanged ~= nil then
				p1.onFramesChanged(p1.sheet, v1)
			end
		end, { p1.onFramesChanged, p1.sheet, v1 })
	end
	return ReactModule.createElement(p1.sheetComponent.Content, {
		isReversed = not FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule or p1.isReversed,
		scrollingFrameRef = UseResult
	}, p1.children)
end

return function(p1)
	-- upvalues: Sheet (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), UseTokensFunction (copy), ReactModule (copy), FFlagBuildExperienceMonetizationNativeUIModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), EventMap (copy), ReactUtilsModule (copy), ChatMessageListModule (copy), BuildEmptyStateModule (copy), FFlagBuildExperienceFTUXLandingCardModule (copy), FFlagBuildExperienceModelPickerModule (copy), BuyMoreRobuxCardModule (copy), AnswerFormContainerModule (copy), ChatConstantsModule (copy), FFlagBuildExperienceChatAccordionScrollAnchorModule (copy), ChatScrollAnchorContextModule (copy), FFlagBuildCheckGamePermissionsModule (copy), ChatPermissionsContextModule (copy), View (copy), FFlagBuildExperienceLibrary (copy), ChatActionsModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), FFlagBuildChatAttachTextFilesModule (copy), FFlagBuildChatAttachPhotosModule (copy), FFlagBuildExperienceInGameShellComposer (copy), FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule (copy), DialogSize (copy), ChatSheetContent (copy), BuildPillMenuPageHostModule (copy), FFlagBuildExperienceInGameShell (copy), BuildPillMenuPortalModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), ChatSessionTelemetryGranularityContextModule (copy), FFlagBuildExperienceUseBuildUIModule (copy), BuildUIChatHostProviderModule (copy), ChatCardEmphasisProviderModule (copy)
	local HasAnswerForm = p1.answerForm ~= nil
	local SheetComponent = p1.sheetComponent or Sheet
	local UseLocalizationResult = UseLocalizationFunction({
		composerPlaceholder = LocalizationStringsModule.CHAT_COMPOSER_PLACEHOLDER
	})
	local UseTokensResult = UseTokensFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseComposedRefResult = UseStateResult2
	
	if FFlagBuildExperienceMonetizationNativeUIModule then
		local OnCloseFunction = p1.onClose
		UseComposedRefResult = ReactUtilsModule.useComposedRef(UseStateResult2, (UseFocusRootFunction({
			isAutoFocusRoot = true,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
			eventMap = EventMap,
			eventHandlers = ReactModule.useMemo(function()
				-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), OnCloseFunction (copy)
				return {
					[FocusNavigationEventNameEnum.NavigateBack] = {
						handler = InputHandlersModule.onRelease(function(p2)
							-- upvalues: OnCloseFunction (upval)
							OnCloseFunction()
							p2:cancel()
						end)
					}
				}
			end, { OnCloseFunction }),
			isFocusable = p1.isOpen
		})))
	end
	local ChatMessageListModuleResult = ChatMessageListModule({
		messages = p1.messages,
		clockBinding = p1.clockBinding,
		localToolActions = p1.localToolActions,
		emptyState = if HasAnswerForm then nil else ReactModule.createElement(BuildEmptyStateModule, if FFlagBuildExperienceFTUXLandingCardModule then { isNewBuildUser = p1.isNewBuildUser } else nil),
		isHistoryLoading = p1.isHistoryLoading,
		onPlaytest = p1.onPlaytest,
		isPlaytestLoading = p1.isPlaytestLoading
	})
	local CreatorCreditRecovery = if FFlagBuildExperienceModelPickerModule then p1.creatorCreditRecovery else nil
	local Element = nil
	
	if CreatorCreditRecovery ~= nil and CreatorCreditRecovery.card.showBuyMoreRobuxCard then
		local Card = CreatorCreditRecovery.card
		Element = ReactModule.createElement(BuyMoreRobuxCardModule, {
			LayoutOrder = 1,
			title = Card.buyMoreRobuxCardTitle,
			description = Card.buyMoreRobuxCardDescription,
			primaryActionText = Card.buyMoreRobuxCardPrimaryActionText,
			onPrimaryAction = Card.onBuyMoreRobuxCardPrimaryAction,
			secondaryActionText = Card.buyMoreRobuxCardSecondaryActionText,
			onSecondaryAction = Card.onBuyMoreRobuxCardSecondaryAction
		})
	end
	if HasAnswerForm then
		ChatMessageListModuleResult.AnswerForm = ReactModule.createElement(AnswerFormContainerModule, {
			LayoutOrder = (#p1.messages + 2) * ChatConstantsModule.MESSAGE_LAYOUT_ORDER_STRIDE,
			state = p1.answerForm,
			actions = p1.localToolActions,
			onSubmitText = p1.onSubmitAnswerText,
			onStop = p1.onStop,
			errorText = p1.composerErrorText,
			isReadOnly = p1.isChatReadOnly
		})
	end
	if FFlagBuildExperienceChatAccordionScrollAnchorModule then
		ChatMessageListModuleResult = {
			ScrollAnchor = ReactModule.createElement(ChatScrollAnchorContextModule.Provider, { value = p1.anchorScrollToInstance }, ChatMessageListModuleResult)
		}
	end
	if FFlagBuildCheckGamePermissionsModule then
		ChatMessageListModuleResult = {
			Permissions = ReactModule.createElement(ChatPermissionsContextModule.Provider, { value = p1.chatPermissions }, ChatMessageListModuleResult)
		}
	end
	local Element1 = ReactModule.createElement(View, {
		testId = "ChatSheet.MessageList",
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, UseTokensResult.Size.Size_800)
		},
		padding = if FFlagBuildExperienceLibrary and p1.reservesHandleSpace == true then { top = UDim.new(0, UseTokensResult.Size.Size_600) } else nil,
		tag = {
			["size-full"] = #p1.messages == 0 and not HasAnswerForm,
			["size-full-0 auto-y"] = #p1.messages > 0 or HasAnswerForm
		}
	}, ChatMessageListModuleResult)
	local Element2 = ReactModule.createElement(ChatActionsModule, {
		LayoutOrder = if Element == nil then nil else 2,
		modelPicker = if FFlagBuildExperienceModelPickerModule then p1.modelPicker else nil,
		composerText = p1.composerText,
		composerErrorText = p1.composerErrorText,
		onComposerChanged = p1.onComposerChanged,
		images = p1.composerImages,
		onImagesChanged = p1.onComposerImagesChanged,
		onRetryImage = p1.onRetryComposerImage,
		isSendBlocked = p1.isComposerSendBlocked,
		tracksExternalText = p1.tracksExternalComposerText,
		resourceAttachments = p1.composerResourceAttachments,
		onAddPastedText = if FFlagBuildChatPasteAsAttachmentModule then p1.onAddComposerPastedText else nil,
		onAddPickedTextFiles = if FFlagBuildChatAttachTextFilesModule then p1.onAddComposerPickedTextFiles else nil,
		onAddPickedImages = if FFlagBuildChatAttachPhotosModule then p1.onAddComposerPickedImages else nil,
		onRemoveResourceAttachment = p1.onRemoveComposerResourceAttachment,
		onActivateResourceAttachment = p1.onActivateComposerResourceAttachment,
		placeholder = UseLocalizationResult.composerPlaceholder,
		textBoxRef = p1.textBoxRef,
		isAssistantResponding = p1.isAssistantResponding,
		canStopAssistantResponse = p1.canStopAssistantResponse,
		canSendWhileResponding = p1.canSendWhileResponding,
		allowsTypingWhileResponding = p1.allowsComposerTypingWhileResponding,
		isReadOnly = p1.isChatReadOnly,
		dictationSurface = p1.dictationSurface,
		getDictationTelemetryGranularity = p1.getDictationTelemetryGranularity,
		onSelectionActivated = if FFlagBuildExperienceInGameShellComposer then p1.onComposerSelectionActivated else nil,
		onCaptureActivated = if FFlagBuildExperienceInGameShellComposer then p1.onComposerCaptureActivated else nil,
		onSend = p1.onSend,
		onStop = p1.onStop,
		promptQueue = p1.promptQueue
	})
	local Element3 = ReactModule.createElement(SheetComponent.Root, {
		ref = UseComposedRefResult,
		isOpen = p1.isOpen,
		snapPoints = if FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule and p1.showsOnlyComposer then nil else p1.snapPoints,
		defaultSnapPointIndex = p1.defaultSnapPointIndex,
		onSnapPointChanged = p1.onSnapPointChanged,
		size = DialogSize.Large,
		onClose = p1.onClose
	}, {
		Content = ReactModule.createElement(ChatSheetContent, {
			setScrollingFrame = p1.scrollingFrameRef,
			sheetComponent = SheetComponent,
			sheet = UseStateResult,
			onFramesChanged = p1.onFramesChanged,
			key = if FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule and p1.showsOnlyComposer then "ComposerOnlyContent" else nil,
			isReversed = if FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule then not p1.showsOnlyComposer else nil
		}, {
			MessageList = if FFlagBuildChatSheetComposerOnlyBeforeFirstPromptModule and p1.showsOnlyComposer then nil else Element1
		}),
		Actions = if HasAnswerForm then nil else ReactModule.createElement(SheetComponent.Actions, nil, {
			Footer = if Element == nil then Element2 else ReactModule.createElement(View, { tag = "col gap-medium size-full-0 auto-y" }, { FundingRecovery = Element, Composer = Element2 })
		}),
		CreatorCreditPage = if CreatorCreditRecovery == nil or CreatorCreditRecovery.page == nil then nil else ReactModule.createElement(BuildPillMenuPageHostModule, CreatorCreditRecovery.page),
		TopBarPillMenu = if FFlagBuildExperienceInGameShell or p1.topBarPillMenuTarget == nil then nil else ReactModule.createElement(BuildPillMenuPortalModule, {
			testId = "build-pill-menu",
			sheet = UseStateResult,
			target = p1.topBarPillMenuTarget,
			onOpenChat = p1.onOpenChat
		})
	})
	
	if FFlagBuildChatAttachmentTelemetryModule and p1.getDictationTelemetryGranularity ~= nil then
		Element3 = ReactModule.createElement(ChatSessionTelemetryGranularityContextModule.Provider, { value = p1.getDictationTelemetryGranularity }, Element3)
	end
	return if FFlagBuildExperienceUseBuildUIModule then ReactModule.createElement(ReactUtilsModule.ContextStack, {
		providers = {
			ReactModule.createElement(BuildUIChatHostProviderModule),
			ReactModule.createElement(ChatCardEmphasisProviderModule)
		}
	}, Element3) else ReactModule.createElement(ChatCardEmphasisProviderModule, nil, Element3)
end