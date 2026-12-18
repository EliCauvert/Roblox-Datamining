local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatAttachmentMenuModule = require(script.Parent.ChatAttachmentMenu)
local ChatComposerAttachmentRowModule = require(script.Parent.ChatComposerAttachmentRow)
local ChatCoreModule = require(BuildUI.ChatCore)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHostModule = require(BuildUI.ChatHost)
local ChatTypesModule = require(BuildUI.ChatCore.chatTypes)
local ModelPickerViewModule = require(script.Parent.ModelPickerView)
local SplitPastedTextFunction = ChatCoreModule.splitPastedText
local Composer = FoundationModule.Composer
local IconButton = FoundationModule.IconButton
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize

local function _(Text: string): string
	return (string.gsub(Text, "^%s*(.-)%s*$", "%1"))
end

return function(Frame)
	-- upvalues: ChatDensityContextModule (copy), ReactModule (copy), ChatHostModule (copy), SplitPastedTextFunction (copy), ButtonVariant (copy), ChatTypesModule (copy), View (copy), ChatComposerAttachmentRowModule (copy), ChatAttachmentMenuModule (copy), ModelPickerViewModule (copy), IconButton (copy), IconName (copy), InputSize (copy), Composer (copy), Text (copy)
	local UseChatDensityResult = ChatDensityContextModule.useChatDensity()
	local Density = Frame.density or UseChatDensityResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): boolean
		-- upvalues: Frame (copy)
		return string.gsub(Frame.composerText:getValue(), "^%s*(.-)%s*$", "%1") ~= ""
	end)
	local UseRefResult = ReactModule.useRef(UseStateResult)
	UseRefResult.current = UseStateResult
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy), Frame (copy), ReactModule (upval)
		local function syncHasText(Text: string)
			-- upvalues: UseRefResult (upval), UseStateResult2 (upval)
			local IsNotReplacedMatch = string.gsub(Text, "^%s*(.-)%s*$", "%1") ~= ""
			
			if IsNotReplacedMatch ~= UseRefResult.current then
				UseRefResult.current = IsNotReplacedMatch
				UseStateResult2(IsNotReplacedMatch)
			end
		end
		
		local IsNotReplacedMatch = string.gsub(Frame.composerText:getValue(), "^%s*(.-)%s*$", "%1") ~= ""
		
		if IsNotReplacedMatch ~= UseRefResult.current then
			UseRefResult.current = IsNotReplacedMatch
			UseStateResult2(IsNotReplacedMatch)
		end
		local SubscribeToBindingFunction = ReactModule.__subscribeToBinding
		
		return if typeof(SubscribeToBindingFunction) == "function" then SubscribeToBindingFunction(Frame.composerText, syncHasText) else nil
	end, { Frame.composerText })
	local ResourceAttachments = Frame.resourceAttachments or {}
	local AmbientResourceAttachments = Frame.ambientResourceAttachments or {}
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: AmbientResourceAttachments (copy), ResourceAttachments (copy)
		if #AmbientResourceAttachments == 0 then
			return ResourceAttachments
		end
		if #ResourceAttachments == 0 then
			return AmbientResourceAttachments
		end
		local Copy = table.clone(ResourceAttachments)
		
		for _, ambientResourceAttachment in AmbientResourceAttachments do
			table.insert(Copy, ambientResourceAttachment)
		end
		return Copy
	end, { ResourceAttachments, AmbientResourceAttachments })
	local CountResourceAttachments = #ResourceAttachments
	local Images = Frame.images or {}
	local v1 = #Images > 0
	local IsHasSendableAttachments: boolean = Frame.hasSendableAttachments == true or v1
	local IsIsReadOnly = Frame.isReadOnly == true
	local IsCanSendWhileResponding: boolean = Frame.isAssistantResponding and Frame.canSendWhileResponding == true
	local NoIsAssistantResponding: boolean = not Frame.isAssistantResponding or IsCanSendWhileResponding
	local IsIsReadOnly1: boolean = IsIsReadOnly or not NoIsAssistantResponding and Frame.allowsTypingWhileResponding ~= true
	local IsNotCanSendWhileResponding: boolean = Frame.canStopAssistantResponse ~= false and Frame.canSendWhileResponding ~= true
	local IsNotCanSendWhileResponding1: boolean = not IsIsReadOnly and (if Frame.isAssistantResponding then IsNotCanSendWhileResponding else Frame.canStopAssistantResponse == true and IsNotCanSendWhileResponding)
	local NoIsNotCanSendWhileResponding1 = not IsNotCanSendWhileResponding1
	local UseStateResult1 = not IsIsReadOnly and (NoIsAssistantResponding and (Frame.isSendBlocked ~= true and (UseStateResult or IsHasSendableAttachments)))
	local CHATQUESTIONCOMPOSERANSWER = if IsCanSendWhileResponding then ChatHostModule.ChatStringKeys.CHAT_QUESTION_COMPOSER_ANSWER else ChatHostModule.ChatStringKeys.CHAT_COMPOSER_PLACEHOLDER
	local Placeholder = Frame.placeholder or ChatHostModule.Translator:FormatByKey(CHATQUESTIONCOMPOSERANSWER)
	local UseRefResult1 = ReactModule.useRef(nil)
	local TextBoxRef = Frame.textBoxRef or UseRefResult1
	local UseResult = ReactModule.useCallback(function(Text: string)
		-- upvalues: Frame (copy), TextBoxRef (copy), SplitPastedTextFunction (upval), UseRefResult (copy), UseStateResult2 (copy)
		if Frame.onTextPasted ~= nil and TextBoxRef.current ~= nil then
			local Current = TextBoxRef.current
			local Value = Frame.composerText:getValue()
			local SplitPastedTextResult = SplitPastedTextFunction(Value, Text, Current.getCursorPosition() or -1)
			
			if SplitPastedTextResult ~= nil then
				Frame.onTextPasted(SplitPastedTextResult.pastedText)
				task.defer(function()
					-- upvalues: Frame (upval), Value (copy), Current (copy), SplitPastedTextResult (copy)
					Frame.onComposerChanged(Value)
					Current.setCursorPosition(SplitPastedTextResult.cursorPosition)
				end)
				
				return
			end
		end
		Frame.onComposerChanged(Text)
		local IsNotReplacedMatch = string.gsub(Text, "^%s*(.-)%s*$", "%1") ~= ""
		
		if IsNotReplacedMatch ~= UseRefResult.current then
			UseRefResult.current = IsNotReplacedMatch
			UseStateResult2(IsNotReplacedMatch)
		end
	end, {
		Frame.onComposerChanged,
		Frame.onTextPasted,
		Frame.composerText,
		TextBoxRef
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: Frame (copy), IsHasSendableAttachments (copy), IsIsReadOnly (copy), NoIsAssistantResponding (copy), UseRefResult (copy), UseStateResult2 (copy)
		local IsNotReplacedMatch = string.gsub(Frame.composerText:getValue(), "^%s*(.-)%s*$", "%1") ~= "" or IsHasSendableAttachments
		
		if IsIsReadOnly or not NoIsAssistantResponding or Frame.isSendBlocked == true or not IsNotReplacedMatch then return end
		if Frame.onSend() then
			local IsNotReplacedMatch1 = string.gsub(Frame.composerText:getValue(), "^%s*(.-)%s*$", "%1") ~= ""
			
			if IsNotReplacedMatch1 ~= UseRefResult.current then
				UseRefResult.current = IsNotReplacedMatch1
				UseStateResult2(IsNotReplacedMatch1)
			end
		end
	end, {
		IsIsReadOnly, NoIsAssistantResponding, Frame.isSendBlocked, Frame.onSend,
		Frame.composerText, IsHasSendableAttachments
	})
	local Emphasis = if UseStateResult1 then ButtonVariant.Emphasis else ButtonVariant.Standard
	local HasOnRemoveResourceAttachment: boolean = Frame.onRemoveResourceAttachment ~= nil or Frame.onDismissAmbientResourceAttachment ~= nil
	local UseResult2 = ReactModule.useCallback(function(p1)
		-- upvalues: CountResourceAttachments (copy), Frame (copy), AmbientResourceAttachments (copy), ChatTypesModule (upval)
		if p1 > CountResourceAttachments then
			local AmbientResourceAttachment = AmbientResourceAttachments[p1 - CountResourceAttachments]
			
			if AmbientResourceAttachment ~= nil and Frame.onDismissAmbientResourceAttachment ~= nil then
				Frame.onDismissAmbientResourceAttachment(ChatTypesModule.getResourceAttachmentUri(AmbientResourceAttachment))
			end
		elseif Frame.onRemoveResourceAttachment ~= nil then
			Frame.onRemoveResourceAttachment(p1)
			
			return
		end
	end, {
		CountResourceAttachments,
		AmbientResourceAttachments,
		Frame.onRemoveResourceAttachment,
		Frame.onDismissAmbientResourceAttachment
	})
	local HasOnActivateResourceAttachment: boolean = Frame.onActivateResourceAttachment ~= nil or Frame.onActivateAmbientResourceAttachment ~= nil
	local UseResult3 = ReactModule.useCallback(function(p1)
		-- upvalues: CountResourceAttachments (copy), Frame (copy), AmbientResourceAttachments (copy), ChatTypesModule (upval)
		if p1 > CountResourceAttachments then
			local AmbientResourceAttachment = AmbientResourceAttachments[p1 - CountResourceAttachments]
			
			if AmbientResourceAttachment ~= nil and Frame.onActivateAmbientResourceAttachment ~= nil then
				Frame.onActivateAmbientResourceAttachment(ChatTypesModule.getResourceAttachmentUri(AmbientResourceAttachment))
			end
		elseif Frame.onActivateResourceAttachment ~= nil then
			Frame.onActivateResourceAttachment(p1)
			
			return
		end
	end, {
		CountResourceAttachments,
		AmbientResourceAttachments,
		Frame.onActivateResourceAttachment,
		Frame.onActivateAmbientResourceAttachment
	})
	local v2: boolean = #UseMemoResult > 0 or v1
	local Element = nil
	
	if Frame.headerAccessory ~= nil or v2 then
		local t = {}
		
		if Frame.headerAccessory ~= nil then
			t.HeaderAccessory = ReactModule.createElement(View, { LayoutOrder = 1, tag = "size-full-0 auto-y" }, { Content = Frame.headerAccessory })
		end
		if v2 then
			t.AttachmentRow = ReactModule.createElement(ChatComposerAttachmentRowModule, {
				LayoutOrder = 2,
				testId = "ChatUI.Composer.AttachmentRow",
				attachments = UseMemoResult,
				images = Images,
				onRemoveAttachment = if IsIsReadOnly or not HasOnRemoveResourceAttachment then nil else UseResult2,
				onActivateAttachment = if IsIsReadOnly or not HasOnActivateResourceAttachment then nil else UseResult3,
				onRemoveImage = if IsIsReadOnly then nil else Frame.onRemoveImage,
				onRetryImage = if IsIsReadOnly then nil else Frame.onRetryImage
			})
		end
		Element = ReactModule.createElement(View, { tag = "col gap-small size-full-0 auto-y" }, t)
	end
	local AttachmentMenuItems = Frame.attachmentMenuItems
	local v3: boolean = AttachmentMenuItems ~= nil and #AttachmentMenuItems > 0
	local HasModelPicker = Frame.modelPicker ~= nil
	local IsAssistantResponding = Frame.isAssistantResponding or IsIsReadOnly
	local Element1 = if v3 or (HasModelPicker or Frame.leadingAccessory ~= nil) then ReactModule.createElement(View, { tag = "row gap-small auto-xy align-y-center" }, {
		AttachMenu = if v3 and AttachmentMenuItems ~= nil then ReactModule.createElement(ChatAttachmentMenuModule, {
			LayoutOrder = 1,
			testId = "ChatUI.Composer.AttachButton",
			items = AttachmentMenuItems,
			isDisabled = IsAssistantResponding
		}) else nil,
		ModelPicker = if Frame.modelPicker == nil then nil else ReactModule.createElement(ModelPickerViewModule, {
			LayoutOrder = 2,
			testId = "ChatUI.ModelPicker",
			config = Frame.modelPicker,
			isDisabled = IsAssistantResponding
		}),
		LeadingAccessory = if Frame.leadingAccessory == nil then nil else ReactModule.createElement(View, { LayoutOrder = 3, tag = "auto-xy" }, { Content = Frame.leadingAccessory })
	}) else nil
	local HasTrailingAccessory: boolean = Frame.trailingAccessory ~= nil or (IsNotCanSendWhileResponding1 or NoIsNotCanSendWhileResponding1)
	local Element2 = if HasTrailingAccessory then ReactModule.createElement(View, { tag = "row gap-small auto-xy align-y-center" }, {
		Trailing = if Frame.trailingAccessory == nil then nil else ReactModule.createElement(View, { LayoutOrder = 1, tag = "auto-xy" }, { Content = Frame.trailingAccessory }),
		StopButton = if IsNotCanSendWhileResponding1 then ReactModule.createElement(IconButton, {
			LayoutOrder = 2,
			isCircular = true,
			testId = "ChatUI.Composer.StopButton",
			icon = IconName.StopSmall,
			size = InputSize.Small,
			variant = ButtonVariant.Standard,
			onActivated = Frame.onStop
		}) else nil,
		SendButton = if NoIsNotCanSendWhileResponding1 then ReactModule.createElement(IconButton, {
			LayoutOrder = 3,
			isCircular = true,
			testId = "ChatUI.Composer.SendButton",
			icon = IconName.ArrowWideShortUp,
			size = InputSize.Small,
			variant = Emphasis,
			isDisabled = not UseStateResult1,
			onActivated = UseResult1
		}) else nil
	}) else nil
	local Inline = if Frame.layout == nil then if Frame.isSingleLine == true then "Inline" elseif HasModelPicker then "Stacked" else "Inline" else Frame.layout
	local ComposerErrorText = Frame.composerErrorText
	local IsNotComposerErrorTextMatch: boolean = ComposerErrorText ~= nil and ComposerErrorText ~= ""
	
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Composer = ReactModule.createElement(Composer, {
			LayoutOrder = 1,
			testId = "ChatUI.Composer",
			text = Frame.composerText,
			onChanged = UseResult,
			onReturnPressed = UseResult1,
			placeholder = Placeholder,
			density = Density,
			isDisabled = IsIsReadOnly1,
			hasError = IsNotComposerErrorTextMatch,
			layout = Inline,
			minLines = Frame.minLines,
			maxLines = Frame.maxLines,
			textBoxRef = TextBoxRef,
			header = Element,
			leading = Element1,
			trailing = Element2
		}),
		ErrorHint = if IsNotComposerErrorTextMatch then ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y text-caption-small text-align-x-left text-align-y-top text-wrap content-action-alert",
			testId = "ChatUI.Composer.ErrorHint",
			Text = ComposerErrorText
		}) else nil
	})
end