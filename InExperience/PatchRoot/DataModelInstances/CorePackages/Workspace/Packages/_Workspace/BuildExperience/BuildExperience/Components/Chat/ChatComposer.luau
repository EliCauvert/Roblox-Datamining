-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 30.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local FFlagBuildExperiencePromptQueueModule = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local FFlagBuildExperienceModelPickerChipShrinkModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPickerChipShrink)
local FFlagBuildExperienceSingleLineComposerModule = require(BuildExperience.Flags.FFlagBuildExperienceSingleLineComposer)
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
local Composer = if require(BuildExperience.Flags.FFlagBuildExperienceUseCommonTextArea) then require(Parent.AppBlox).Composer else require(BuildExperience.FoundationFork.TextArea)
local UseReleaseFocusOnDownSwipeModule = require(script.Parent.useReleaseFocusOnDownSwipe)
local SplitPastedTextModule = require(script.Parent.splitPastedText)
local IconButton = FoundationModule.IconButton
local EducationalTooltip = FoundationModule.EducationalTooltip
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function trimMessage(Text: string): string
	return string.gsub(Text, "^%s*(.-)%s*$", "%1")
end

local function releaseFocusThen(p1, p2)
	return function()
		-- upvalues: p1 (copy), p2 (copy)
		if p1 ~= nil and p1.current ~= nil then
			p1.current.releaseFocus()
		end
		p2()
	end
end

local function followsBindingText(Frame): boolean --[[ Line: 130 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperiencePromptQueueModule (copy)
	return Frame.tracksExternalText == true or FFlagBuildExperiencePromptQueueModule and Frame.queuesWhileResponding ~= nil
end

local function queuesWhileRespondingOf(Frame): boolean --[[ Line: 135 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperiencePromptQueueModule (copy)
	return FFlagBuildExperiencePromptQueueModule and Frame.queuesWhileResponding == true
end

local function typingStateOf(p1, p2)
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

local function isAttachDisabledOf(Frame, Enabled): boolean --[[ Line: 156 | Recovered 1 call inlined by the compiler ]]
	return Frame.isReadOnly == true or Frame.isAssistantResponding and not Enabled
end

local function showsResponseStopButton(Frame): boolean --[[ Line: 162 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceModelPickerModule (copy)
	local IsNotCanSendWhileResponding: boolean = Frame.canStopAssistantResponse ~= false and Frame.canSendWhileResponding ~= true
	
	return if Frame.isAssistantResponding then IsNotCanSendWhileResponding else FFlagBuildExperienceModelPickerModule and (Frame.canStopAssistantResponse == true and IsNotCanSendWhileResponding)
end

local function blocksSend(Enabled1, HasComposerErrorText, Enabled, IsIsReadOnly) --[[ Line: 170 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagBuildExperienceModelPickerModule (copy)
	return Enabled1 or ((if FFlagBuildExperienceModelPickerModule then Enabled == true else HasComposerErrorText or Enabled == true) or IsIsReadOnly)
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

return function(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Callback (copy), SignalsModule (copy), FFlagBuildExperienceComposerDictationModule (copy), UseComposerDictationStateModule (copy), FFlagBuildExperienceComposerDictationRecordingRowModule (copy), FFlagBuildExperiencePromptQueueModule (copy), FFlagBuildExperienceLibrary (copy), FFlagBuildExperienceModelPickerModule (copy), FFlagBuildChatPasteAsAttachmentModule (copy), FFlagBuildChatAttachmentMenuModule (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (copy), SplitPastedTextModule (copy), UseReleaseFocusOnDownSwipeModule (copy), FFlagBuildExperienceSingleLineComposerModule (copy), FFlagBuildExperienceModelPickerChipShrinkModule (copy), View (copy), ChatAttachmentMenuContainerModule (copy), FFlagBuildChatAttachmentTelemetryModule (copy), IconButton (copy), IconName (copy), InputSize (copy), ButtonVariant (copy), ModelPickerContainerModule (copy), FFlagBuildExperienceInGameShellComposer (copy), IsDictationSupportedModule (copy), ChatComposerDictationButtonModule (copy), ChatActionsRowModule (copy), attachFtuxTooltip (copy), Composer (copy), FFlagBuildChatAttachmentsInComposerModule (copy), showsResponseStopButton (copy), queuesWhileRespondingOf (copy), isAttachDisabledOf (copy), followsBindingText (copy), blocksSend (copy)
	local UseTokensResult = UseTokensFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local CallbackResult = Callback()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), SignalsModule (upval)
		local IsReplacedMatch = string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") == ""
		local Signal, Signal2 = SignalsModule.createSignal(IsReplacedMatch)
		
		return {
			getIsComposerEmpty = Signal,
			setIsComposerEmpty = Signal2
		}
	end, { Frame.text })
	local Dictation = Frame.dictation
	local UseComposerDictationStateModuleResult = if FFlagBuildExperienceComposerDictationModule then UseComposerDictationStateModule(if Dictation == nil then "other" else Dictation.surface, if Dictation == nil then nil else Dictation.getTelemetryGranularity, Frame.text) else nil
	local IsBusy = UseComposerDictationStateModuleResult ~= nil and UseComposerDictationStateModuleResult.isBusy
	local Enabled = false
	
	local function UseStateResult2(_) end
	
	local v1 = nil
	local UseResult = nil
	local Enabled1 = false
	
	local function v66(_) end
	
	if FFlagBuildExperienceComposerDictationRecordingRowModule then
		Enabled, UseStateResult2 = ReactModule.useState(false)
		local UseStateResult2_1
		v1, UseStateResult2_1 = ReactModule.useState(nil)
		UseResult = ReactModule.useCallback(function(p1, p2)
			-- upvalues: UseStateResult2 (ref), UseStateResult2_1 (copy)
			UseStateResult2(p1)
			UseStateResult2_1(if p1 then p2 else nil)
		end, {})
		Enabled1, v66 = ReactModule.useState(false)
	end
	local Telemetry = if UseComposerDictationStateModuleResult == nil then nil else UseComposerDictationStateModuleResult.telemetry
	local QueuesWhileRespondingOfResult: boolean = queuesWhileRespondingOf(Frame)
	local IsNotCanSendWhileResponding: boolean = Frame.isAssistantResponding and Frame.canSendWhileResponding ~= true
	local Flag = false
	
	if FFlagBuildExperienceLibrary and Frame.allowsTypingWhileResponding == true then
		Flag = IsNotCanSendWhileResponding
		IsNotCanSendWhileResponding = false
	end
	if QueuesWhileRespondingOfResult then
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
	local IsAttachDisabledOf: boolean = isAttachDisabledOf(Frame, QueuesWhileRespondingOfResult)
	local HasComposerErrorText = Frame.composerErrorText ~= nil
	local HasSendableAttachments = if Frame.images == nil then FFlagBuildChatPasteAsAttachmentModule and Frame.hasSendableAttachments else #Frame.images > 0 or FFlagBuildChatPasteAsAttachmentModule and Frame.hasSendableAttachments
	local HasOnOpenCaptureGallery: boolean = if FFlagBuildChatAttachmentMenuModule then #Frame.attachmentMenuItems > 0 else Frame.isAttachmentSupported and Frame.onOpenCaptureGallery ~= nil
	local IsOpen = false
	
	local function v86(_) end
	
	if FFlagBuildExperienceFTUXChipSendGuidanceModule then
		IsOpen, v86 = ReactModule.useState(false)
		ReactModule.useEffect(function()
			-- upvalues: Frame (copy), v86 (ref)
			if Frame.isFtuxSendGated ~= true then
				v86(false)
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
	local UseResult11 = ReactModule.useCallback(function()
		-- upvalues: Flag1 (copy), FFlagBuildExperienceComposerDictationModule (upval), IsBusy (copy), FFlagBuildExperienceFTUXChipSendGuidanceModule (upval), Frame (copy), IsIsReadOnly (copy), FFlagBuildExperienceModelPickerModule (upval), HasComposerErrorText (copy), HasSendableAttachments (copy), v86 (ref), Telemetry (copy), UseMemoResult (copy)
		if Flag1 or FFlagBuildExperienceComposerDictationModule and IsBusy then return end
		if not FFlagBuildExperienceFTUXChipSendGuidanceModule or Frame.isFtuxSendGated ~= true then
			if FFlagBuildExperienceFTUXChipSendGuidanceModule then
				v86(false)
			end
			local Value = if FFlagBuildExperienceComposerDictationModule then Frame.text:getValue() else ""
			
			if Frame.onSend() then
				if FFlagBuildExperienceComposerDictationModule and Telemetry ~= nil then
					Telemetry.logSend(Value)
				end
				UseMemoResult.setIsComposerEmpty(not FFlagBuildExperienceModelPickerModule or string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") == "")
			end
		elseif not IsIsReadOnly and (FFlagBuildExperienceModelPickerModule or not HasComposerErrorText) and (Frame.isSendBlocked ~= true and (string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") ~= "" or HasSendableAttachments)) then
			v86(true)
		end
	end, List)
	
	if FFlagBuildExperienceComposerDictationRecordingRowModule then
		ReactModule.useEffect(function()
			-- upvalues: Enabled1 (ref), IsBusy (copy), v66 (ref), Flag1 (copy), HasComposerErrorText (copy), Frame (copy), IsIsReadOnly (copy), FFlagBuildExperienceModelPickerModule (upval), UseResult11 (copy)
			if Enabled1 and not IsBusy then
				v66(false)
				local IsSendBlocked = Frame.isSendBlocked
				
				if not Flag1 and (not (if FFlagBuildExperienceModelPickerModule then IsSendBlocked == true else HasComposerErrorText or IsSendBlocked == true) and not IsIsReadOnly) then
					UseResult11()
				end
			end
		end, {
			Enabled1, IsBusy, UseResult11, Flag1, HasComposerErrorText,
			Frame.isSendBlocked, IsIsReadOnly
		})
	end
	local UseResult2 = ReactModule.useCallback(function()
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
		local FollowsBindingTextResult: boolean = followsBindingText(Frame)
		ReactModule.useEffect(function()
			-- upvalues: FollowsBindingTextResult (copy), UseMemoResult (copy), ReactModule (upval), Frame (copy)
			if FollowsBindingTextResult then
				local SubscribeToBindingResult = ReactModule.__subscribeToBinding(Frame.text, function(Text: string)
					-- upvalues: UseMemoResult (upval)
					UseMemoResult.setIsComposerEmpty(string.gsub(Text, "^%s*(.-)%s*$", "%1") == "")
				end)
				UseMemoResult.setIsComposerEmpty(string.gsub(Frame.text:getValue(), "^%s*(.-)%s*$", "%1") == "")
				
				return SubscribeToBindingResult
			else
				return nil
			end
		end, { FollowsBindingTextResult, Frame.text, UseMemoResult })
	end
	UseReleaseFocusOnDownSwipeModule(UseRefResult, Frame.textBoxRef)
	local IsNotIsSingleLine = if FFlagBuildExperienceSingleLineComposerModule then FFlagBuildExperienceModelPickerModule and Frame.isSingleLine ~= true else FFlagBuildExperienceModelPickerModule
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
	local Element = if HasOnOpenCaptureGallery or ModelPicker ~= nil then if Enabled then nil else ReactModule.createElement(View, {
		padding = {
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
			isDisabled = IsAttachDisabledOf,
			telemetry = if FFlagBuildChatAttachmentTelemetryModule then Frame.attachmentTelemetry else nil,
			LayoutOrder = LayoutOrder
		}) else nil elseif HasOnOpenCaptureGallery then ReactModule.createElement(IconButton, {
			isCircular = true,
			testId = "ChatComposer.AttachImage",
			LayoutOrder = LayoutOrder,
			icon = IconName.PlusSmall,
			isDisabled = IsAttachDisabledOf,
			onActivated = UseResult2,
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
	local ShowsResponseStopButtonResult: boolean = FFlagBuildExperienceComposerDictationRecordingRowModule
	
	if ShowsResponseStopButtonResult then
		ShowsResponseStopButtonResult = showsResponseStopButton(Frame)
	end
	local Inverted: boolean = Enabled and (IsNotIsSingleLine and not ShowsResponseStopButtonResult)
	local CreateElementFunction1 = ReactModule.createElement
	local Data = {
		LayoutOrder = LayoutOrder1,
		padding = {
			top = UDim.new(0, UseTokensResult.Size.Size_200),
			bottom = UDim.new(0, UseTokensResult.Size.Size_200 - 1),
			left = UDim.new(0, if Inverted then Size100 else 0),
			right = UDim.new(0, Size100)
		},
		tag = {
			["auto-xy"] = not Inverted,
			["fill auto-y"] = Inverted,
			["row align-y-center gap-xsmall"] = HasOnSelectionActivated1
		}
	}
	local T = {}
	local Element1 = nil
	
	if FFlagBuildExperienceInGameShellComposer and Frame.onSelectionActivated ~= nil and not Enabled then
		local TextBoxRef = Frame.textBoxRef
		local OnSelectionActivated = Frame.onSelectionActivated
		Element1 = ReactModule.createElement(IconButton, {
			LayoutOrder = 1,
			isCircular = true,
			testId = "ChatComposer.Select",
			icon = IconName.CursorStars,
			isDisabled = IsAttachDisabledOf,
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
	T.Select = Element1
	local Element2 = nil
	
	if FFlagBuildExperienceInGameShellComposer and (Frame.onCaptureActivated ~= nil and not Enabled) then
		local TextBoxRef1 = Frame.textBoxRef
		local OnCaptureActivatedFunction = Frame.onCaptureActivated
		Element2 = ReactModule.createElement(IconButton, {
			LayoutOrder = 2,
			isCircular = true,
			testId = "ChatComposer.Capture",
			icon = IconName.FrameCameraCenter,
			isDisabled = IsAttachDisabledOf,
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
	T.Capture = Element2
	local Dictation1 = nil
	
	if IsDictationSupportedModule1 then
		local CreateElementFunction = ReactModule.createElement
		local Data1 = {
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
				-- upvalues: v66 (ref)
				v66(true)
			end else nil
		}
		local IsSendDisabled = nil
		
		if FFlagBuildExperienceComposerDictationRecordingRowModule then
			local IsSendBlocked = Frame.isSendBlocked
			IsSendDisabled = blocksSend(Flag1, HasComposerErrorText, IsSendBlocked, IsIsReadOnly)
		else
			IsSendDisabled = nil
		end
		Data1.isSendDisabled = IsSendDisabled
		Data1.fillsRow = if FFlagBuildExperienceComposerDictationRecordingRowModule then IsNotIsSingleLine and not ShowsResponseStopButtonResult else nil
		Dictation1 = CreateElementFunction(ChatComposerDictationButtonModule, Data1)
	else
		Dictation1 = nil
	end
	T.Dictation = Dictation1
	T.Actions = if Enabled and not ShowsResponseStopButtonResult then nil else ReactModule.createElement(ChatActionsRowModule, {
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
		onSend = UseResult11,
		onStop = Frame.onStop
	})
	local AttachFtuxTooltipResult = CreateElementFunction1(View, Data, T)
	local AttachFtuxTooltipResult2 = nil
	
	if FFlagBuildExperienceFTUXChipSendGuidanceModule and Frame.isFtuxSendGated == true then
		AttachFtuxTooltipResult, AttachFtuxTooltipResult2 = attachFtuxTooltip(AttachFtuxTooltipResult, {
			isInFooter = IsNotIsSingleLine,
			trailingRef = CallbackResult,
			layoutOrder = LayoutOrder1,
			isOpen = IsOpen,
			onClose = function()
				-- upvalues: v86 (ref)
				v86(false)
			end
		})
	end
	return ReactModule.createElement(Composer, {
		label = "",
		text = Frame.text,
		onChanged = UseResult1,
		hint = if FFlagBuildExperienceComposerDictationModule and UseComposerDictationStateModuleResult ~= nil then Frame.composerErrorText or UseComposerDictationStateModuleResult.notice else Frame.composerErrorText,
		hasError = HasComposerErrorText,
		placeholder = v1 or (Frame.placeholder or ""),
		width = UDim.new(1, 0),
		size = InputSize.Large,
		maxLines = Frame.maxLines or 5,
		isDisabled = IsDisabled,
		onReturnPressed = UseResult11,
		textBoxRef = Frame.textBoxRef,
		ref = UseRefResult,
		composerDebug = Frame.composerDebug,
		LayoutOrder = Frame.LayoutOrder,
		leadingElement = if IsNotIsSingleLine then nil else Element,
		trailingElement = if IsNotIsSingleLine then nil else AttachFtuxTooltipResult,
		footerElement = if IsNotIsSingleLine then ReactModule.createElement(View, { tag = "row align-y-center size-full-0 auto-y" }, {
			Leading = Element,
			Spacer = if Inverted then nil else ReactModule.createElement(View, { LayoutOrder = 2, tag = "fill" }),
			Trailing = AttachFtuxTooltipResult,
			FtuxTooltip = AttachFtuxTooltipResult2
		}) else nil,
		headerElement = if FFlagBuildChatAttachmentsInComposerModule then Frame.attachmentRow else nil
	})
end