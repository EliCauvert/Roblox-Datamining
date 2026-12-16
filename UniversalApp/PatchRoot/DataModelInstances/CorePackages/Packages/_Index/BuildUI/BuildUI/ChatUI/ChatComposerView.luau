local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(BuildUI.ChatCore)
local ChatHostModule = require(BuildUI.ChatHost)
local ChatImagePreviewListModule = require(script.Parent.ChatImagePreviewList)
local ChatResourceAttachmentListModule = require(script.Parent.ChatResourceAttachmentList)
local _ = require(BuildUI.ChatCore.chatTypes)
local IconButton = FoundationModule.IconButton
local TextInput = FoundationModule.TextInput
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize

local function _(Text: string): string
	return (string.gsub(Text, "^%s*(.-)%s*$", "%1"))
end

return function(Frame)
	-- upvalues: ReactModule (copy), ChatHostModule (copy), ButtonVariant (copy), View (copy), ChatImagePreviewListModule (copy), ChatResourceAttachmentListModule (copy), TextInput (copy), InputSize (copy), IconButton (copy), IconName (copy)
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
	local Images = Frame.images or {}
	local v1 = #Images > 0
	local IsIsReadOnly = Frame.isReadOnly == true
	local IsCanSendWhileResponding: boolean = Frame.isAssistantResponding and Frame.canSendWhileResponding == true
	local NoIsAssistantResponding: boolean = not Frame.isAssistantResponding or IsCanSendWhileResponding
	local IsIsReadOnly1: boolean = IsIsReadOnly or not NoIsAssistantResponding and Frame.allowsTypingWhileResponding ~= true
	local IsCanStopAssistantResponse: boolean = not IsIsReadOnly and (Frame.isAssistantResponding and Frame.canStopAssistantResponse ~= false)
	local NoIsCanStopAssistantResponse: boolean = not IsCanStopAssistantResponse or IsCanSendWhileResponding
	local UseStateResult1 = not IsIsReadOnly and (NoIsAssistantResponding and (Frame.isSendBlocked ~= true and (UseStateResult or v1)))
	local CHATQUESTIONCOMPOSERANSWER = if IsCanSendWhileResponding then ChatHostModule.ChatStringKeys.CHAT_QUESTION_COMPOSER_ANSWER else ChatHostModule.ChatStringKeys.CHAT_COMPOSER_PLACEHOLDER
	local Placeholder = Frame.placeholder or ChatHostModule.Translator:FormatByKey(CHATQUESTIONCOMPOSERANSWER)
	local UseResult = ReactModule.useCallback(function(Text: string)
		-- upvalues: Frame (copy), UseRefResult (copy), UseStateResult2 (copy)
		Frame.onComposerChanged(Text)
		local IsNotReplacedMatch = string.gsub(Text, "^%s*(.-)%s*$", "%1") ~= ""
		
		if IsNotReplacedMatch ~= UseRefResult.current then
			UseRefResult.current = IsNotReplacedMatch
			UseStateResult2(IsNotReplacedMatch)
		end
	end, { Frame.onComposerChanged })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: Frame (copy), v1 (copy), IsIsReadOnly (copy), NoIsAssistantResponding (copy), UseRefResult (copy), UseStateResult2 (copy)
		local IsNotReplacedMatch = string.gsub(Frame.composerText:getValue(), "^%s*(.-)%s*$", "%1") ~= "" or v1
		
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
		Frame.composerText, v1
	})
	local Emphasis = if UseStateResult1 then ButtonVariant.Emphasis else ButtonVariant.Standard
	local t = {}
	
	if Frame.headerAccessory ~= nil then
		t.HeaderAccessory = ReactModule.createElement(View, { LayoutOrder = 1, tag = "size-full-0 auto-y" }, { Content = Frame.headerAccessory })
	end
	if v1 then
		t.Images = ReactModule.createElement(ChatImagePreviewListModule, {
			LayoutOrder = 2,
			testId = "ChatUI.Composer.Images",
			itemTestIdPrefix = "ChatUI.Composer.Image",
			images = Images,
			onRemove = if IsIsReadOnly then nil else Frame.onRemoveImage,
			onRetry = if IsIsReadOnly then nil else Frame.onRetryImage
		})
	end
	if #ResourceAttachments > 0 then
		t.Attachments = ReactModule.createElement(ChatResourceAttachmentListModule, {
			LayoutOrder = 3,
			testId = "ChatUI.Composer.Attachments",
			itemTestIdPrefix = "ChatUI.Composer.Attachment",
			attachments = ResourceAttachments,
			onRemove = if IsIsReadOnly then nil else Frame.onRemoveResourceAttachment,
			onActivateAttachment = if IsIsReadOnly then nil else Frame.onActivateResourceAttachment
		})
	end
	t.InputRow = ReactModule.createElement(View, {
		LayoutOrder = 4,
		tag = "row gap-small size-full-0 auto-y align-y-center"
	}, {
		Leading = if Frame.leadingAccessory == nil then nil else ReactModule.createElement(View, { LayoutOrder = 1, tag = "auto-xy" }, { Content = Frame.leadingAccessory }),
		Input = ReactModule.createElement(View, { LayoutOrder = 2, tag = "fill auto-y" }, {
			Field = ReactModule.createElement(TextInput, {
				label = "",
				testId = "ChatUI.Composer.Input",
				text = Frame.composerText,
				onChanged = UseResult,
				onReturnPressed = UseResult1,
				placeholder = Placeholder,
				size = InputSize.Medium,
				width = UDim.new(1, 0),
				isDisabled = IsIsReadOnly1,
				hasError = Frame.composerErrorText ~= nil,
				hint = Frame.composerErrorText,
				textBoxRef = Frame.textBoxRef
			})
		}),
		Trailing = if Frame.trailingAccessory == nil then nil else ReactModule.createElement(View, { LayoutOrder = 3, tag = "auto-xy" }, { Content = Frame.trailingAccessory }),
		StopButton = if IsCanStopAssistantResponse then ReactModule.createElement(IconButton, {
			LayoutOrder = 4,
			isCircular = true,
			testId = "ChatUI.Composer.StopButton",
			icon = IconName.StopSmall,
			size = InputSize.Small,
			variant = ButtonVariant.Standard,
			onActivated = Frame.onStop
		}) else nil,
		SendButton = if NoIsCanStopAssistantResponse then ReactModule.createElement(IconButton, {
			LayoutOrder = 5,
			isCircular = true,
			testId = "ChatUI.Composer.SendButton",
			icon = IconName.ArrowWideShortUp,
			size = InputSize.Small,
			variant = Emphasis,
			isDisabled = not UseStateResult1,
			onActivated = UseResult1
		}) else nil
	})
	
	return ReactModule.createElement(View, {
		tag = "col gap-small size-full-0 auto-y padding-medium bg-surface-100 stroke-standard stroke-default radius-large",
		testId = "ChatUI.Composer",
		LayoutOrder = Frame.LayoutOrder
	}, t)
end