local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceModelPickerChipShrinkModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPickerChipShrink)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceFTUXChipSendGuidanceModule = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipSendGuidance)
local FFlagBuildChatPasteAsAttachmentModule = require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)
local FFlagBuildChatAttachmentMenuModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)
local FFlagBuildExperienceComposerDictationModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local FFlagBuildChatAttachmentsInComposerModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)
local FFlagBuildExperienceComposerDictationRecordingRowModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationRecordingRow)
local FFlagBuildChatAttachmentTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local FFlagBuildExperienceComposerFtuxDictationLayoutModule = require(BuildExperience.Flags.FFlagBuildExperienceComposerFtuxDictationLayout)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local _ = require(BuildExperience.Chat.chatTypes)
local ModelPickerContainerModule = if FFlagBuildExperienceModelPickerModule then require(BuildExperience.Components.ModelPicker.ModelPickerContainer) else nil
local ChatActionsRowModule = require(script.Parent.ChatActionsRow)
local ChatAttachmentMenuContainerModule = require(script.Parent.ChatAttachmentMenuContainer)
local ChatComposerDictationButtonModule = if FFlagBuildExperienceComposerDictationModule then require(script.Parent.ChatComposerDictationButton) else nil
local IsDictationSupportedModule = require(BuildExperience.utils.isDictationSupported)
local _ = require(script.Parent.createComposerDictationTelemetry)
local _ = require(script.Parent.createComposerAttachmentTelemetry)
local UseComposerDictationStateModule = require(script.Parent.useComposerDictationState)
local FFlagBuildExperienceUseFoundationComposerModule = require(BuildExperience.Flags.FFlagBuildExperienceUseFoundationComposer)
local Composer = if require(BuildExperience.Flags.FFlagBuildExperienceUseCommonTextArea) then require(Parent.AppBlox).Composer else require(BuildExperience.FoundationFork.TextArea)
local UseReleaseFocusOnDownSwipeModule = require(script.Parent.useReleaseFocusOnDownSwipe)
local SplitPastedTextModule = require(script.Parent.splitPastedText)
local IconButton = FoundationModule.IconButton
local EducationalTooltip = FoundationModule.EducationalTooltip
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function _(Text: string): string
	return string.gsub(Text, "^%s*(.-)%s*$", "%1")
end

local _ = function(p1, p2)
	return function()
		-- upvalues: p1 (copy), p2 (copy)
		if p1 ~= nil and p1.current ~= nil then
			p1.current.releaseFocus()
		end
		p2()
	end
end

local _ = function(p1): boolean
	-- upvalues: FFlagBuildExperiencePromptQueueModule (copy)
	return p1.tracksExternalText == true or FFlagBuildExperiencePromptQueueModule and p1.queuesWhileResponding ~= nil
end

local _ = function(p1): boolean
	-- upvalues: FFlagBuildExperiencePromptQueueModule (copy)
	return FFlagBuildExperiencePromptQueueModule and p1.queuesWhileResponding == true
end

local _ = function(p1, p2)
	-- upvalues: FFlagBuildExperienceLibrary (copy)
	local IsNotCanSendWhileResponding: boolean = p1.isAssistantResponding and p1.canSendWhileResponding ~= true
	local Flag = false
	
	if FFlagBuildExperienceLibrary and p1.allowsTypingWhileResponding == true then
		Flag = IsNotCanSendWhileResponding
		IsNotCanSendWhileResponding = false
	end
	if p2 then
		Flag = false
		IsNotCanSendWhileResponding = false
	end
	return IsNotCanSendWhileResponding, Flag
end

local _ = function(p1, p2): boolean
	return p1.isReadOnly == true or p1.isAssistantResponding and not p2
end

local _ = function(p1, p2): boolean
	-- upvalues: FFlagBuildExperiencePromptQueueModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), FFlagBuildExperienceModelPickerModule (copy)
	local IsNotCanSendWhileResponding: boolean = p1.canStopAssistantResponse ~= false and p1.canSendWhileResponding ~= true
	local Inverted: boolean = FFlagBuildExperiencePromptQueueModule and p1.queuesWhileResponding == true and (p1.isAssistantResponding and (not p2 and not (FFlagBuildExperienceFTUXChipSendGuidanceModule and p1.isFtuxSendGated == true)))
	
	return if p1.isAssistantResponding then IsNotCanSendWhileResponding and not Inverted else FFlagBuildExperienceModelPickerModule and (p1.canStopAssistantResponse == true and (IsNotCanSendWhileResponding and not Inverted))
end

local _ = function(p1, p2, Enabled, p3)
	-- upvalues: FFlagBuildExperienceModelPickerModule (copy)
	return p1 or ((if FFlagBuildExperienceModelPickerModule then Enabled == true else p2 or Enabled == true) or p3)
end

local function attachFtuxTooltip(Anchor, p1)
	-- upvalues: FFlagBuildExperienceComposerFtuxDictationLayoutModule (copy), ReactModule (copy), EducationalTooltip (copy), FoundationModule (copy)
	local TrailingRef = if FFlagBuildExperienceComposerFtuxDictationLayoutModule and p1.isInFooter then p1.trailingRef else nil
	local Element = ReactModule.createElement(EducationalTooltip, {
		hasActions = false,
		hasSecondaryButtons = false,
		showSteps = false,
		text = "Pick a chip, or edit the prompt yourself, to send",
		title = "",
		LayoutOrder = if TrailingRef == nil then p1.layoutOrder else nil,
		anchorRef = TrailingRef,
		align = FoundationModule.Enums.PopoverAlign.End,
		isOpen = p1.isOpen,
		onPressedOutside = p1.onClose,
		side = FoundationModule.Enums.PopoverSide.Top
	}, if TrailingRef == nil then { Anchor = Anchor } else nil)
	
	if TrailingRef == nil then
		return Element, nil
	else
		return ReactModule.cloneElement(Anchor, { ref = TrailingRef }), Element
	end
end

local function useTrailingRef()
	-- upvalues: ReactModule (copy)
	return ReactModule.useRef(nil)
end

local function useNoTrailingRef()
	return nil
end

local Callback = if FFlagBuildExperienceComposerFtuxDictationLayoutModule then useTrailingRef else useNoTrailingRef

local function renderFoundationComposer(p1)
	-- upvalues: ReactModule (copy), FFlagBuildExperienceComposerDictationModule (copy), View (copy), FoundationModule (copy), FFlagBuildChatAttachmentsInComposerModule (copy), Text (copy)
	local Props = p1.props
	local ComposerErrorText = if FFlagBuildExperienceComposerDictationModule then Props.composerErrorText or p1.dictationNotice else Props.composerErrorText
	
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = Props.LayoutOrder
	}, {
		Composer = ReactModule.createElement(FoundationModule.Composer, {
			LayoutOrder = 1,
			text = Props.text,
			onChanged = p1.onChanged,
			hasError = p1.hasComposerError,
			placeholder = p1.dictationPlaceholder or (Props.placeholder or ""),
			width = UDim.new(1, 0),
			maxLines = Props.maxLines or 5,
			isDisabled = p1.isDisabled,
			onReturnPressed = p1.onSend,
			textBoxRef = Props.textBoxRef,
			ref = p1.composerRef,
			layout = if p1.usesFooter then FoundationModule.Enums.ComposerLayout.Stacked else FoundationModule.Enums.ComposerLayout.Inline,
			header = if FFlagBuildChatAttachmentsInComposerModule then Props.attachmentRow else nil,
			leading = p1.leadingElement,
			trailing = if p1.ftuxTooltipElement == nil then p1.trailingElement else ReactModule.createElement(ReactModule.Fragment, nil, {
				Trailing = p1.trailingElement,
				FtuxTooltip = p1.ftuxTooltipElement
			})
		}),
		Hint = if ComposerErrorText ~= nil and ComposerErrorText ~= "" then ReactModule.createElement(Text, {
			LayoutOrder = 2,
			testId = "--foundation-composer--hint",
			Text = ComposerErrorText,
			tag = {
				["size-full-0 auto-y text-caption-small text-wrap text-align-x-left text-align-y-top"] = true,
				["content-action-alert"] = p1.hasComposerError,
				["content-muted"] = p1.isDisabled and not p1.hasComposerError,
				["content-default"] = not p1.isDisabled and not p1.hasComposerError
			}
		}) else nil
	})
end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Callback (copy), SignalsModule (copy), FFlagBuildExperienceComposerDictationModule (copy), UseComposerDictationStateModule (copy), FFlagBuildExperienceComposerDictationRecordingRowModule (copy), FFlagBuildExperiencePromptQueueModule (copy), FFlagBuildExperienceLibrary (copy), FFlagBuildExperienceModelPickerModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), FFlagBuildChatAttachmentMenuModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), SplitPastedTextModule (copy), UseReleaseFocusOnDownSwipeModule (copy), FFlagBuildExperienceModelPickerChipShrinkModule (copy), View (copy), FFlagBuildExperienceUseFoundationComposerModule (copy), ChatAttachmentMenuContainerModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), IconButton (copy), IconName (copy), InputSize (copy), ButtonVariant (copy), ModelPickerContainerModule (copy), FFlagBuildExperienceInGameShellComposer (copy), IsDictationSupportedModule (copy), ChatComposerDictationButtonModule (copy), ChatActionsRowModule (copy), attachFtuxTooltip (copy), renderFoundationComposer (copy), Composer (copy), FFlagBuildChatAttachmentsInComposerModule (copy)
	local UseTokensResult = UseTokensFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local CallbackResult = Callback()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), SignalsModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") == "")
		
		return {
			getIsComposerEmpty = Signal,
			setIsComposerEmpty = Signal2
		}
	end, { Frame.text })
	local Dictation = Frame.dictation
	local UseComposerDictationStateModuleResult = if FFlagBuildExperienceComposerDictationModule then UseComposerDictationStateModule(if Dictation == nil then "other" else Dictation.surface, if Dictation == nil then nil else Dictation.getTelemetryGranularity, Frame.text) else nil
	local IsBusy = UseComposerDictationStateModuleResult ~= nil and UseComposerDictationStateModuleResult.isBusy
	local v1 = false
	
	local function UseStateResult2(_) end
	
	local DictationPlaceholder = nil
	local UseResult = nil
	local v2 = false
	
	local function v71(_) end
	
	if FFlagBuildExperienceComposerDictationRecordingRowModule then
		v1, UseStateResult2 = ReactModule.useState(false)
		local UseStateResult2_1
		DictationPlaceholder, UseStateResult2_1 = ReactModule.useState(nil)
		UseResult = ReactModule.useCallback(function(p1, p2)
			-- upvalues: UseStateResult2 (ref), UseStateResult2_1 (copy)
			UseStateResult2(p1)
			UseStateResult2_1(if p1 then p2 else nil)
		end, {})
		v2, v71 = ReactModule.useState(false)
	end
	local Telemetry = if UseComposerDictationStateModuleResult == nil then nil else UseComposerDictationStateModuleResult.telemetry
	local IsQueuesWhileResponding: boolean = FFlagBuildExperiencePromptQueueModule and Frame.queuesWhileResponding == true
	local IsNotCanSendWhileResponding: boolean = Frame.isAssistantResponding and Frame.canSendWhileResponding ~= true
	local Flag = false
	
	if FFlagBuildExperienceLibrary and Frame.allowsTypingWhileResponding == true then
		Flag = IsNotCanSendWhileResponding
		IsNotCanSendWhileResponding = false
	end
	if IsQueuesWhileResponding then
		Flag = false
		IsNotCanSendWhileResponding = false
	end
	local IsDisabled: boolean = IsNotCanSendWhileResponding
	local Flag1: boolean = Flag
	local ModelPicker = if FFlagBuildExperienceModelPickerModule then Frame.modelPicker else nil
	local IsIsReadOnly = Frame.isReadOnly == true
	
	if IsIsReadOnly then
		IsDisabled = true
	end
	local IsIsReadOnly1: boolean = Frame.isReadOnly == true or Frame.isAssistantResponding and not IsQueuesWhileResponding
	local HasComposerErrorText = Frame.composerErrorText ~= nil
	local HasSendableAttachments = if Frame.images == nil then FFlagBuildChatPasteAsAttachmentModule and Frame.hasSendableAttachments else #Frame.images > 0 or FFlagBuildChatPasteAsAttachmentModule and Frame.hasSendableAttachments
	local HasOnOpenCaptureGallery: boolean = if FFlagBuildChatAttachmentMenuModule then #Frame.attachmentMenuItems > 0 else Frame.isAttachmentSupported and Frame.onOpenCaptureGallery ~= nil
	local IsOpen = false
	
	local function v91(_) end
	
	if FFlagBuildExperienceFTUXChipSendGuidanceModule then
		IsOpen, v91 = ReactModule.useState(false)
		ReactModule.useEffect(function()
			-- upvalues: Frame (copy), v91 (ref)
			if Frame.isFtuxSendGated ~= true then
				v91(false)
			end
		end, { Frame.isFtuxSendGated })
	end
	local UseResult1 = if FFlagBuildChatPasteAsAttachmentModule then ReactModule.useCallback(function(Text: string)
		-- upvalues: Frame (copy), SplitPastedTextModule (upval), UseMemoResult (copy)
		if Frame.onTextPasted ~= nil and Frame.textBoxRef ~= nil and Frame.textBoxRef.current ~= nil then
			local Current = Frame.textBoxRef.current
			local Value = Frame.text:getValue()
			local SplitPastedTextModuleResult = SplitPastedTextModule(Value, Text, Current.getCursorPosition() or -1)
			
			if SplitPastedTextModuleResult ~= nil and Frame.onTextPasted(SplitPastedTextModuleResult.pastedText) then
				task.defer(function()
					-- upvalues: Frame (upval), Value (copy), Current (copy), SplitPastedTextModuleResult (copy)
					Frame.onChanged(Value)
					Current.setCursorPosition(SplitPastedTextModuleResult.cursorPosition)
				end)
				
				return
			end
		end
		UseMemoResult.setIsComposerEmpty(string.gsub(Text, "^%s*(.-)%s*$", "%1") == "")
		Frame.onChanged(Text)
	end, {
		Frame.onChanged,
		UseMemoResult,
		Frame.onTextPasted,
		Frame.text,
		Frame.textBoxRef
	}) else ReactModule.useCallback(function(Text: string)
		-- upvalues: UseMemoResult (copy), Frame (copy)
		UseMemoResult.setIsComposerEmpty(string.gsub(Text, "^%s*(.-)%s*$", "%1") == "")
		Frame.onChanged(Text)
	end, { Frame.onChanged, UseMemoResult })
	local List = if FFlagBuildExperienceFTUXChipSendGuidanceModule then {
		Frame.onSend, UseMemoResult, Flag1, IsIsReadOnly, HasComposerErrorText,
		Frame.isSendBlocked, Frame.isFtuxSendGated, HasSendableAttachments, Frame.text
	} else {
		Frame.onSend,
		UseMemoResult,
		Flag1,
		if FFlagBuildExperienceModelPickerModule then Frame.text else nil
	}
	
	if FFlagBuildExperienceComposerDictationModule then
		table.insert(List, IsBusy)
		table.insert(List, Telemetry)
		table.insert(List, Frame.text)
	end
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: Flag1 (copy), FFlagBuildExperienceComposerDictationModule (upval), IsBusy (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (upval), Frame (copy), IsIsReadOnly (copy), FFlagBuildExperienceModelPickerModule (upval), HasComposerErrorText (copy), HasSendableAttachments (copy), v91 (ref), Telemetry (copy), UseMemoResult (copy)
		if Flag1 or FFlagBuildExperienceComposerDictationModule and IsBusy then return end
		if not FFlagBuildExperienceFTUXChipSendGuidanceModule or Frame.isFtuxSendGated ~= true then
			if FFlagBuildExperienceFTUXChipSendGuidanceModule then
				v91(false)
			end
			local Value = if FFlagBuildExperienceComposerDictationModule then Frame.text:getValue() else ""
			
			if Frame.onSend() then
				if FFlagBuildExperienceComposerDictationModule and Telemetry ~= nil then
					Telemetry.logSend(Value)
				end
				UseMemoResult.setIsComposerEmpty(not FFlagBuildExperienceModelPickerModule or string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") == "")
			end
			return
		elseif not IsIsReadOnly and (FFlagBuildExperienceModelPickerModule or not HasComposerErrorText) and (Frame.isSendBlocked ~= true and (string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") ~= "" or HasSendableAttachments)) then
			v91(true)
		end
	end, List)
	
	if FFlagBuildExperienceComposerDictationRecordingRowModule then
		ReactModule.useEffect(function()
			-- upvalues: v2 (ref), IsBusy (copy), v71 (ref), Flag1 (copy), HasComposerErrorText (copy), Frame (copy), IsIsReadOnly (copy), FFlagBuildExperienceModelPickerModule (upval), UseResult2 (copy)
			if v2 and not IsBusy then
				v71(false)
				local IsSendBlocked = Frame.isSendBlocked
				
				if not Flag1 and (not (if FFlagBuildExperienceModelPickerModule then IsSendBlocked == true else HasComposerErrorText or IsSendBlocked == true) and not IsIsReadOnly) then
					UseResult2()
				end
			end
		end, {
			v2, IsBusy, UseResult2, Flag1, HasComposerErrorText, Frame.isSendBlocked,
			IsIsReadOnly
		})
	end
	local UseResult21 = ReactModule.useCallback(function()
		-- upvalues: Frame (copy)
		if Frame.textBoxRef ~= nil and Frame.textBoxRef.current ~= nil then
			Frame.textBoxRef.current.releaseFocus()
		end
		if Frame.onOpenCaptureGallery ~= nil then
			Frame.onOpenCaptureGallery()
		end
	end, { Frame.textBoxRef, Frame.onOpenCaptureGallery })
	
	if FFlagBuildExperienceModelPickerModule then
		ReactModule.useEffect(function()
			-- upvalues: UseMemoResult (copy), ReactModule (upval), Frame (copy)
			local SubscribeToBindingResult = ReactModule.__subscribeToBinding(Frame.text, function(Text: string)
				-- upvalues: UseMemoResult (upval)
				UseMemoResult.setIsComposerEmpty(string.gsub(Text, "^%s*(.-)%s*$", "%1") == "")
			end)
			UseMemoResult.setIsComposerEmpty(string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") == "")
			
			return SubscribeToBindingResult
		end, { Frame.text, UseMemoResult })
	elseif FFlagBuildExperienceLibrary or FFlagBuildExperiencePromptQueueModule then
		local IsTracksExternalText: boolean = Frame.tracksExternalText == true or FFlagBuildExperiencePromptQueueModule and Frame.queuesWhileResponding ~= nil
		ReactModule.useEffect(function()
			-- upvalues: IsTracksExternalText (copy), UseMemoResult (copy), ReactModule (upval), Frame (copy)
			if IsTracksExternalText then
				local SubscribeToBindingResult = ReactModule.__subscribeToBinding(Frame.text, function(Text: string)
					-- upvalues: UseMemoResult (upval)
					UseMemoResult.setIsComposerEmpty(string.gsub(Text, "^%s*(.-)%s*$", "%1") == "")
				end)
				UseMemoResult.setIsComposerEmpty(string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") == "")
				
				return SubscribeToBindingResult
			else
				return nil
			end
		end, { IsTracksExternalText, Frame.text, UseMemoResult })
	end
	UseReleaseFocusOnDownSwipeModule(UseRefResult, Frame.textBoxRef)
	local IsNotIsSingleLine: boolean = FFlagBuildExperienceModelPickerModule and Frame.isSingleLine ~= true
	local Size100 = UseTokensResult.Size.Size_100
	local RowAlignYCenterGapSmallShrinkAutoXy = "auto-xy"
	local LayoutOrder: number? = nil
	local LayoutOrder1: number? = nil
	
	if IsNotIsSingleLine then
		Size100 = UseTokensResult.Padding.Small - UseTokensResult.Stroke.Standard
		RowAlignYCenterGapSmallShrinkAutoXy = if FFlagBuildExperienceModelPickerChipShrinkModule then "row align-y-center gap-small shrink auto-xy" else "row align-y-center gap-small auto-xy"
		LayoutOrder = 1
		LayoutOrder1 = 3
	end
	local Element3 = if HasOnOpenCaptureGallery or ModelPicker ~= nil then if v1 then nil else ReactModule.createElement(View, {
		padding = if FFlagBuildExperienceUseFoundationComposerModule then nil else {
			top = UDim.new(0, UseTokensResult.Size.Size_200),
			bottom = UDim.new(0, UseTokensResult.Size.Size_200 - 1),
			left = UDim.new(0, Size100),
			right = if IsNotIsSingleLine and FFlagBuildExperienceModelPickerChipShrinkModule then UDim.new(0, UseTokensResult.Gap.Small) else nil
		},
		tag = RowAlignYCenterGapSmallShrinkAutoXy
	}, {
		Attach = if FFlagBuildChatAttachmentMenuModule then if HasOnOpenCaptureGallery then ReactModule.createElement(ChatAttachmentMenuContainerModule, {
			testId = "ChatComposer.AttachImage",
			items = Frame.attachmentMenuItems,
			isDisabled = IsIsReadOnly1,
			telemetry = if FFlagBuildChatAttachmentTelemetryModule then Frame.attachmentTelemetry else nil,
			LayoutOrder = LayoutOrder
		}) else nil elseif HasOnOpenCaptureGallery then ReactModule.createElement(IconButton, {
			isCircular = true,
			testId = "ChatComposer.AttachImage",
			LayoutOrder = LayoutOrder,
			icon = IconName.PlusSmall,
			isDisabled = IsIsReadOnly1,
			onActivated = UseResult21,
			size = InputSize.Small,
			variant = ButtonVariant.Standard
		}) else nil,
		Picker = if ModelPicker == nil then nil else ReactModule.createElement(ModelPickerContainerModule, {
			LayoutOrder = 2,
			internalTesting = ModelPicker.internalTesting,
			data = ModelPicker.data,
			selectedId = ModelPicker.selectedId,
			onSelect = ModelPicker.onSelect,
			isDisabled = Frame.isAssistantResponding or (IsIsReadOnly or ModelPicker.isDisabled == true)
		})
	}) else nil
	local HasOnSelectionActivated: boolean = FFlagBuildExperienceInGameShellComposer and (Frame.onSelectionActivated ~= nil or Frame.onCaptureActivated ~= nil)
	local IsDictationSupportedModule1 = FFlagBuildExperienceComposerDictationModule and IsDictationSupportedModule()
	local HasOnSelectionActivated1 = HasOnSelectionActivated or IsDictationSupportedModule1
	local NoInverted: boolean = FFlagBuildExperienceComposerDictationRecordingRowModule
	
	if NoInverted then
		local IsSendBlocked = Frame.isSendBlocked
		local IsNotCanSendWhileResponding1: boolean = Frame.canStopAssistantResponse ~= false and Frame.canSendWhileResponding ~= true
		local Inverted: boolean = FFlagBuildExperiencePromptQueueModule and Frame.queuesWhileResponding == true and (Frame.isAssistantResponding and (not (Flag1 or ((if FFlagBuildExperienceModelPickerModule then IsSendBlocked == true else HasComposerErrorText or IsSendBlocked == true) or IsIsReadOnly)) and not (FFlagBuildExperienceFTUXChipSendGuidanceModule and Frame.isFtuxSendGated == true)))
		NoInverted = if Frame.isAssistantResponding then IsNotCanSendWhileResponding1 and not Inverted else FFlagBuildExperienceModelPickerModule and (Frame.canStopAssistantResponse == true and (IsNotCanSendWhileResponding1 and not Inverted))
	end
	local NoNoInverted: boolean = v1 and (IsNotIsSingleLine and not NoInverted)
	local CreateElementFunction1 = ReactModule.createElement
	local config1 = {
		LayoutOrder = LayoutOrder1,
		padding = if FFlagBuildExperienceUseFoundationComposerModule then nil else {
			top = UDim.new(0, UseTokensResult.Size.Size_200),
			bottom = UDim.new(0, UseTokensResult.Size.Size_200 - 1),
			left = UDim.new(0, if NoNoInverted then Size100 else 0),
			right = UDim.new(0, Size100)
		},
		tag = {
			["auto-xy"] = not NoNoInverted,
			["fill auto-y"] = NoNoInverted,
			["row align-y-center gap-xsmall"] = HasOnSelectionActivated1
		}
	}
	local t = {}
	local Element1 = nil
	
	if FFlagBuildExperienceInGameShellComposer and Frame.onSelectionActivated ~= nil and not v1 then
		local TextBoxRef = Frame.textBoxRef
		local OnSelectionActivated = Frame.onSelectionActivated
		Element1 = ReactModule.createElement(IconButton, {
			LayoutOrder = 1,
			isCircular = true,
			testId = "ChatComposer.Select",
			icon = IconName.CursorStars,
			isDisabled = IsIsReadOnly1,
			onActivated = function()
				-- upvalues: TextBoxRef (copy), OnSelectionActivated (copy)
				if TextBoxRef ~= nil and TextBoxRef.current ~= nil then
					TextBoxRef.current.releaseFocus()
				end
				OnSelectionActivated()
			end,
			size = InputSize.Small,
			variant = ButtonVariant.Utility
		})
	else
		Element1 = nil
	end
	t.Select = Element1
	local Element2 = nil
	
	if FFlagBuildExperienceInGameShellComposer and Frame.onCaptureActivated ~= nil and not v1 then
		local TextBoxRef1 = Frame.textBoxRef
		local OnCaptureActivatedFunction = Frame.onCaptureActivated
		Element2 = ReactModule.createElement(IconButton, {
			LayoutOrder = 2,
			isCircular = true,
			testId = "ChatComposer.Capture",
			icon = IconName.FrameCameraCenter,
			isDisabled = IsIsReadOnly1,
			onActivated = function()
				-- upvalues: TextBoxRef1 (copy), OnCaptureActivatedFunction (copy)
				if TextBoxRef1 ~= nil and TextBoxRef1.current ~= nil then
					TextBoxRef1.current.releaseFocus()
				end
				OnCaptureActivatedFunction()
			end,
			size = InputSize.Small,
			variant = ButtonVariant.Utility
		})
	else
		Element2 = nil
	end
	t.Capture = Element2
	local Element = nil
	
	if IsDictationSupportedModule1 then
		local CreateElementFunction = ReactModule.createElement
		local config = {
			LayoutOrder = 3,
			getText = function()
				-- upvalues: Frame (copy)
				return Frame.text:getValue()
			end,
			onTextChanged = function(Text: string)
				-- upvalues: UseMemoResult (copy), Frame (copy)
				UseMemoResult.setIsComposerEmpty(string.gsub(Text, "^%s*(.-)%s*$", "%1") == "")
				Frame.onChanged(Text)
			end,
			isDisabled = IsDisabled or (IsIsReadOnly or Dictation ~= nil and Dictation.isSurfaceVisible == false),
			textBoxRef = Frame.textBoxRef,
			onBusyChanged = UseComposerDictationStateModuleResult.onBusyChanged,
			onNoticeChanged = UseComposerDictationStateModuleResult.onNoticeChanged,
			telemetry = Telemetry,
			onTranscript = if Dictation == nil then nil else Dictation.onTranscript,
			onRecordingRowChanged = UseResult,
			onSendRequested = if FFlagBuildExperienceComposerDictationRecordingRowModule then function()
				-- upvalues: v71 (ref)
				v71(true)
			end else nil
		}
		local IsSendDisabled = nil
		
		if FFlagBuildExperienceComposerDictationRecordingRowModule then
			local IsSendBlocked = Frame.isSendBlocked
			IsSendDisabled = Flag1 or ((if FFlagBuildExperienceModelPickerModule then IsSendBlocked == true else HasComposerErrorText or IsSendBlocked == true) or IsIsReadOnly)
		else
			IsSendDisabled = nil
		end
		config.isSendDisabled = IsSendDisabled
		config.fillsRow = if FFlagBuildExperienceComposerDictationRecordingRowModule then IsNotIsSingleLine and not NoInverted else nil
		Element = CreateElementFunction(ChatComposerDictationButtonModule, config)
	else
		Element = nil
	end
	t.Dictation = Element
	t.Actions = if v1 and not NoInverted then nil else ReactModule.createElement(ChatActionsRowModule, {
		LayoutOrder = if IsDictationSupportedModule1 then 4 elseif HasOnSelectionActivated then 3 else nil,
		isAssistantResponding = Frame.isAssistantResponding,
		canStopAssistantResponse = Frame.canStopAssistantResponse,
		canSendWhileResponding = Frame.canSendWhileResponding,
		queuesWhileResponding = Frame.queuesWhileResponding,
		getIsComposerEmpty = UseMemoResult.getIsComposerEmpty,
		hasAttachments = HasSendableAttachments,
		isSendDisabled = (if FFlagBuildExperienceModelPickerModule then Frame.isSendBlocked == true else HasComposerErrorText or Frame.isSendBlocked == true) or (IsIsReadOnly or IsBusy),
		isFtuxSendGated = if FFlagBuildExperienceFTUXChipSendGuidanceModule then Frame.isFtuxSendGated else nil,
		isStopDisabled = IsIsReadOnly,
		onSend = UseResult2,
		onStop = Frame.onStop
	})
	local Element4 = CreateElementFunction1(View, config1, t)
	local FtuxTooltip = nil
	
	if FFlagBuildExperienceFTUXChipSendGuidanceModule and Frame.isFtuxSendGated == true then
		Element4, FtuxTooltip = attachFtuxTooltip(Element4, {
			isInFooter = IsNotIsSingleLine,
			trailingRef = CallbackResult,
			layoutOrder = LayoutOrder1,
			isOpen = IsOpen,
			onClose = function()
				-- upvalues: v91 (ref)
				v91(false)
			end
		})
	end
	return if FFlagBuildExperienceUseFoundationComposerModule then renderFoundationComposer({
		props = Frame,
		onChanged = UseResult1,
		onSend = UseResult2,
		hasComposerError = HasComposerErrorText,
		dictationPlaceholder = DictationPlaceholder,
		dictationNotice = if UseComposerDictationStateModuleResult == nil then nil else UseComposerDictationStateModuleResult.notice,
		isDisabled = IsDisabled,
		composerRef = UseRefResult,
		usesFooter = IsNotIsSingleLine,
		leadingElement = Element3,
		trailingElement = Element4,
		ftuxTooltipElement = FtuxTooltip
	}) else ReactModule.createElement(Composer, {
		label = "",
		text = Frame.text,
		onChanged = UseResult1,
		hint = if FFlagBuildExperienceComposerDictationModule and UseComposerDictationStateModuleResult ~= nil then Frame.composerErrorText or UseComposerDictationStateModuleResult.notice else Frame.composerErrorText,
		hasError = HasComposerErrorText,
		placeholder = DictationPlaceholder or (Frame.placeholder or ""),
		width = UDim.new(1, 0),
		size = InputSize.Large,
		maxLines = Frame.maxLines or 5,
		isDisabled = IsDisabled,
		onReturnPressed = UseResult2,
		textBoxRef = Frame.textBoxRef,
		ref = UseRefResult,
		composerDebug = Frame.composerDebug,
		LayoutOrder = Frame.LayoutOrder,
		leadingElement = if IsNotIsSingleLine then nil else Element3,
		trailingElement = if IsNotIsSingleLine then nil else Element4,
		footerElement = if IsNotIsSingleLine then ReactModule.createElement(View, { tag = "row align-y-center size-full-0 auto-y" }, {
			Leading = Element3,
			Spacer = if NoNoInverted then nil else ReactModule.createElement(View, { LayoutOrder = 2, tag = "fill" }),
			Trailing = Element4,
			FtuxTooltip = FtuxTooltip
		}) else nil,
		headerElement = if FFlagBuildChatAttachmentsInComposerModule then Frame.attachmentRow else nil
	})
end