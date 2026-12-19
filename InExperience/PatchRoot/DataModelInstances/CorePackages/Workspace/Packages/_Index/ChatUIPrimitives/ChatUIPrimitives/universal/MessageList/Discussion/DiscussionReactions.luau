local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseDismissOnEscapeOrMenuModule = require(ChatUIPrimitives.Hooks.useDismissOnEscapeOrMenu)
local RestoreSelectionIfStrandedModule = require(ChatUIPrimitives.Hooks.restoreSelectionIfStranded)
local FFlagExpChatMessageListThreadsAndReactionsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListThreadsAndReactions)
local _ = require(script.Parent.Parent.Parent.Types)

local function ReactionGlyph(Frame: Frame)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	local Display = Frame.option.display
	
	return if Display.image == nil then ReactModule.createElement(FoundationModule.Text, {
		tag = "auto-xy text-body-large",
		Text = Display.unicode or Frame.option.label,
		LayoutOrder = Frame.LayoutOrder
	}) else ReactModule.createElement(FoundationModule.Image, {
		tag = "size-500-500",
		Image = Display.image,
		LayoutOrder = Frame.LayoutOrder
	})
end

local function ReactionPill(Frame)
	-- upvalues: ReactModule (copy), FoundationModule (copy), ReactionGlyph (copy)
	local OnToggleFunction = Frame.onToggle
	local Id = Frame.option.id
	local IsSelected = Frame.isSelected
	
	return ReactModule.createElement(FoundationModule.View, {
		LayoutOrder = Frame.LayoutOrder,
		tag = {
			["row align-y-center gap-xsmall auto-xy padding-x-small padding-y-xsmall stroke-standard radius-circle"] = true,
			["stroke-emphasis bg-shift-300"] = Frame.isSelected,
			["stroke-default bg-shift-100"] = not Frame.isSelected
		},
		onActivated = ReactModule.useCallback(function()
			-- upvalues: OnToggleFunction (copy), Id (copy), IsSelected (copy)
			OnToggleFunction(Id, not IsSelected)
		end, { OnToggleFunction, Id, IsSelected }),
		testId = `discussion-reaction-{Frame.option.id}`
	}, {
		Glyph = ReactModule.createElement(ReactionGlyph, { LayoutOrder = 1, option = Frame.option }),
		Count = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy text-caption-large content-default",
			LayoutOrder = 2,
			Text = tostring(Frame.count)
		})
	})
end

local function PickerOption(Frame)
	-- upvalues: ReactModule (copy), FoundationModule (copy), ReactionGlyph (copy)
	local OnPickFunction = Frame.onPick
	local Id = Frame.option.id
	local IsSelected = Frame.isSelected
	
	return ReactModule.createElement(FoundationModule.View, {
		LayoutOrder = Frame.LayoutOrder,
		tag = {
			["auto-xy padding-xsmall radius-medium"] = true,
			["bg-shift-300"] = IsSelected
		},
		onActivated = ReactModule.useCallback(function()
			-- upvalues: OnPickFunction (copy), Id (copy), IsSelected (copy)
			OnPickFunction(Id, not IsSelected)
		end, { OnPickFunction, Id, IsSelected }),
		testId = `discussion-reaction-picker--{Id}`
	}, {
		Glyph = ReactModule.createElement(ReactionGlyph, { option = Frame.option })
	})
end

local MemoResult = if FFlagExpChatMessageListThreadsAndReactionsModule then ReactModule.memo(ReactionPill) else ReactionPill
local MemoResult1 = if FFlagExpChatMessageListThreadsAndReactionsModule then ReactModule.memo(PickerOption) else PickerOption

return function(Frame)
	-- upvalues: ReactModule (copy), UseDismissOnEscapeOrMenuModule (copy), Parent (copy), RestoreSelectionIfStrandedModule (copy), MemoResult (copy), MemoResult1 (copy), FoundationModule (copy)
	local v1: boolean = Frame.canAdd ~= false and #Frame.options > 0
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local V18: boolean = UseStateResult and v1
	ReactModule.useEffect(function()
		-- upvalues: v1 (copy), UseStateResult2 (copy)
		if not v1 then
			UseStateResult2(false)
		end
	end, { v1 })
	local UseRefResult = ReactModule.useRef(-1e999)
	local OnToggleFunction = Frame.onToggle
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy)
		local t = {}
		
		for _, option in Frame.options do
			t[option.id] = option
		end
		return t
	end, { Frame.options })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Frame (copy)
		local t = {}
		
		for _, reaction in Frame.reactions do
			if reaction.reactedByViewer then
				t[reaction.reactionId] = true
			end
		end
		return t
	end, { Frame.reactions })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
		if os.clock() - UseRefResult.current >= 0.3 then
			UseStateResult2(function(p1): boolean
				return not p1
			end)
			
			return
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy)
		UseRefResult.current = os.clock()
		UseStateResult2(false)
	end, {})
	local UseResult2 = ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseStateResult2 (copy), OnToggleFunction (copy)
		UseStateResult2(false)
		OnToggleFunction(p1, p2)
	end, { OnToggleFunction })
	UseDismissOnEscapeOrMenuModule(V18, UseResult1)
	local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
	local UseFocusRootResult = FocusNavigationUtilsModule.useFocusRoot({
		isAutoFocusRoot = true,
		surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isFocusable = V18
	})
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseLastInputModeResult = FocusNavigationUtilsModule.useLastInputMode()
	local UseRefResult2 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), V18 (copy), UseLastInputModeResult (copy), RestoreSelectionIfStrandedModule (upval), UseRefResult1 (copy)
		if UseRefResult2.current and not V18 and UseLastInputModeResult == "Focus" then
			RestoreSelectionIfStrandedModule(game:GetService("GuiService"), UseRefResult1.current)
		end
		UseRefResult2.current = V18
	end, { V18, UseLastInputModeResult })
	local Elements = {}
	
	for LayoutOrder, reaction in Frame.reactions do
		local UseMemoResultEntry = UseMemoResult[reaction.reactionId]
		
		if UseMemoResultEntry ~= nil and reaction.count > 0 then
			Elements[`Pill{reaction.reactionId}`] = ReactModule.createElement(MemoResult, {
				option = UseMemoResultEntry,
				count = reaction.count,
				isSelected = reaction.reactedByViewer,
				onToggle = OnToggleFunction,
				LayoutOrder = LayoutOrder
			})
		end
	end
	local Element = nil
	
	if V18 then
		local Elements1 = {}
		
		for LayoutOrder1, option in Frame.options do
			Elements1[`Option{option.id}`] = ReactModule.createElement(MemoResult1, {
				option = option,
				isSelected = UseMemoResult1[option.id] == true,
				onPick = UseResult2,
				LayoutOrder = LayoutOrder1
			})
		end
		Element = ReactModule.createElement(FoundationModule.Popover.Content, { onPressedOutside = UseResult1, ref = UseFocusRootResult }, {
			Options = ReactModule.createElement(FoundationModule.View, {
				tag = "row wrap gap-xsmall auto-xy padding-small",
				testId = "discussion-reaction-picker",
				Size = UDim2.fromOffset(240, 0)
			}, Elements1)
		})
	end
	Elements.Add = if v1 then ReactModule.createElement(FoundationModule.Popover.Root, { isOpen = V18 }, {
		Anchor = ReactModule.createElement(FoundationModule.Popover.Anchor, { LayoutOrder = #Frame.reactions + 1 }, {
			Button = ReactModule.createElement(FoundationModule.View, {
				tag = "auto-xy padding-xsmall radius-circle bg-shift-200",
				testId = "discussion-add-reaction",
				ref = UseRefResult1,
				onActivated = UseResult
			}, {
				Icon = ReactModule.createElement(FoundationModule.Icon, {
					name = FoundationModule.Enums.IconName.SquareFaceEmoji,
					size = FoundationModule.Enums.IconSize.Small
				})
			})
		}),
		Content = Element
	}) else nil
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "row wrap align-y-center gap-xsmall size-full-0 auto-y",
		testId = "discussion-reactions",
		LayoutOrder = Frame.LayoutOrder
	}, Elements)
end