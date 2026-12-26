-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local _ = require(Parent.ReactFocusNavigation)
local _ = require(script.Parent.useNotInterestedSheetViewModel)
local Button = FoundationModule.Button
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local TextArea = FoundationModule.TextArea
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local FillBehavior = FoundationModule.Enums.FillBehavior
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}
local List = {
	"irrelevant",
	"boring",
	"offensive",
	"misleading",
	"other"
}
local Config = {
	title = "Feature.Moments.Title.NotInterested",
	irrelevant = "Feature.Moments.Label.NotInterested.Irrelevant",
	boring = "Feature.Moments.Label.NotInterested.Boring",
	offensive = "Feature.Moments.Label.NotInterested.Offensive",
	misleading = "Feature.Moments.Label.NotInterested.Misleading",
	other = "Feature.Moments.Label.NotInterested.Other",
	otherTitle = "Feature.Moments.Title.NotInterested.TellUsMore",
	otherPlaceholder = "Feature.Moments.Placeholder.NotInterested.TellUsMore",
	submit = "Feature.Moments.Action.Submit"
}

local function FeedbackInput(p1)
	-- upvalues: ReactModule (copy), View (copy), TextArea (copy)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		local Current = UseRefResult.current
		
		if Current ~= nil then
			Current.focus()
		end
	end, {})
	
	return ReactModule.createElement(View, { tag = "size-full-0 auto-y padding-top-xsmall" }, {
		TextArea = ReactModule.createElement(TextArea, {
			label = "",
			numLines = 4,
			testId = "moments-not-interested-other-textarea",
			placeholder = p1.placeholder,
			text = p1.text,
			onChanged = p1.onChanged,
			width = UDim.new(1, 0),
			textBoxRef = UseRefResult
		})
	})
end

return ReactModule.memo(function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), FocusNavigationUtilsModule (copy), Map (copy), List (copy), View (copy), Text (copy), Sheet (copy), FeedbackInput (copy), Button (copy), ButtonVariant (copy), FillBehavior (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local ShowOtherFeedback = p1.showOtherFeedback
	local OnCloseFunction = p1.onClose
	local UseFocusRootResult = FocusNavigationUtilsModule.useFocusRoot({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.PopUp,
		eventMap = Map,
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
		end, { OnCloseFunction })
	})
	local Elements = {}
	
	if not ShowOtherFeedback then
		for i = 1, #List do
			local Item = List[i]
			Elements[Item] = ReactModule.createElement(View, {
				tag = "row align-y-center size-full-0 auto-y padding-medium radius-medium",
				LayoutOrder = i,
				onActivated = function()
					-- upvalues: p1 (copy), Item (copy)
					p1.onSelectOption(Item)
				end,
				testId = `moments-not-interested-option-{Item}`
			}, {
				Label = ReactModule.createElement(Text, {
					tag = "auto-xy text-body-large content-emphasis",
					Text = UseLocalizationResult[Item]
				})
			})
		end
	end
	return ReactModule.createElement(Sheet.Root, {
		isOpen = true,
		testId = "moments-not-interested-options-sheet",
		onClose = OnCloseFunction,
		ref = UseFocusRootResult
	}, {
		Header = ReactModule.createElement(Sheet.Header, nil, {
			Title = ReactModule.createElement(Text, {
				tag = "auto-xy text-heading-small content-emphasis",
				Text = if ShowOtherFeedback then UseLocalizationResult.otherTitle else UseLocalizationResult.title
			})
		}),
		Content = ReactModule.createElement(Sheet.Content, nil, {
			FeedbackInput = if ShowOtherFeedback then ReactModule.createElement(FeedbackInput, {
				text = p1.otherText,
				onChanged = p1.onOtherTextChanged,
				placeholder = UseLocalizationResult.otherPlaceholder
			}) else nil,
			OptionsList = if ShowOtherFeedback then nil else ReactModule.createElement(View, {
				tag = "col gap-small size-full-0 auto-y padding-bottom-large"
			}, Elements)
		}),
		Actions = if ShowOtherFeedback then ReactModule.createElement(Sheet.Actions, nil, {
			SubmitButton = ReactModule.createElement(Button, {
				testId = "moments-not-interested-other-submit",
				text = UseLocalizationResult.submit,
				variant = ButtonVariant.Emphasis,
				fillBehavior = FillBehavior.Fill,
				onActivated = p1.onSubmitOther
			})
		}) else nil
	})
end)