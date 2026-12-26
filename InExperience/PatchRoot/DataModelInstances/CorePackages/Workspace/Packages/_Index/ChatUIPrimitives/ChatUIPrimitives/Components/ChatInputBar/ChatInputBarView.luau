-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.7ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local FoundationModule = require(Parent.Foundation)
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local FFlagChatInputBarGuardInvalidUtf8 = require(Parent.SharedFlags).FFlagChatInputBarGuardInvalidUtf8
local FFlagExpChatComposerTextWrap = require(Parent.SharedFlags).FFlagExpChatComposerTextWrap
local FFlagExpChatHidePlaceholderUnderOverlayModule = require(ChatUIPrimitives.Flags.FFlagExpChatHidePlaceholderUnderOverlay)
local FFlagExpChatComposerKeepTrayEntryMountedModule = require(ChatUIPrimitives.Flags.FFlagExpChatComposerKeepTrayEntryMounted)
local FFlagExpChatComposerKeepTrayEntryOnDisabledOverlayModule = require(ChatUIPrimitives.Flags.FFlagExpChatComposerKeepTrayEntryOnDisabledOverlay)
local FFlagExpChatComposerReportFocusAfterPickModule = require(ChatUIPrimitives.Flags.FFlagExpChatComposerReportFocusAfterPick)
local FFlagExpChatAutocompleteResyncKeyboardOnPickModule = require(ChatUIPrimitives.Flags.FFlagExpChatAutocompleteResyncKeyboardOnPick)
local FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule = require(ChatUIPrimitives.Flags.FFlagExpChatLegacyAutocompleteReportFocusAfterPick)
local GetTextLengthIfValidUtf8Module = require(script.Parent.getTextLengthIfValidUtf8)
local ChannelChipModule = require(script.Parent.ChannelChip)
local _ = require(ChatUIPrimitives.universal.Autocomplete.AutocompleteTypes)
local ChatAutocompleteDropdownModule = require(script.Parent.Autocomplete.ChatAutocompleteDropdown)
local UseChatAutocompleteEngineModule = require(script.Parent.Autocomplete.useChatAutocompleteEngine)
local UseAutocompleteSourcesModule = require(ChatUIPrimitives.universal.Autocomplete.useAutocompleteSources)
local ExpressionTrayViewModule = require(ChatUIPrimitives.Components.ExpressionTray.ExpressionTrayView)
local UseExpressionTrayModule = require(ChatUIPrimitives.Hooks.useExpressionTray)

local function getPlaceholderText(Props) --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagExpChatHidePlaceholderUnderOverlayModule (copy)
	return if FFlagExpChatHidePlaceholderUnderOverlayModule and Props.centerOverlay ~= nil and Props.centerOverlayTextHidden then "" else Props.placeholderText or ""
end

local function fade(Transparency: number, TransparencyValue): number --[[ Line: 48 | Recovered 7 calls inlined by the compiler ]]
	return Transparency + TransparencyValue * (1 - Transparency)
end

local function deriveTransparency(A: number, TransparencyValue)
	-- upvalues: ReactIsModule (copy), fade (copy)
	if ReactIsModule.isBinding(TransparencyValue) then
		return TransparencyValue:map(function(p1): number
			-- upvalues: A (copy), fade (upval)
			return fade(A, p1)
		end)
	else
		return fade(A, TransparencyValue)
	end
end

local function deriveBackgroundStyle(SurfaceColor, A: number, TransparencyValue)
	-- upvalues: ReactIsModule (copy), fade (copy)
	if ReactIsModule.isBinding(TransparencyValue) then
		return TransparencyValue:map(function(p1)
			-- upvalues: SurfaceColor (copy), A (copy), fade (upval)
			return { Color3 = SurfaceColor, Transparency = fade(A, p1) }
		end)
	else
		return {
			Color3 = SurfaceColor,
			Transparency = fade(A, TransparencyValue)
		}
	end
end

local function withVariant(Tbl, Variant) --[[ Line: 82 | Recovered 2 calls inlined by the compiler ]]
	local Copy = table.clone(Tbl)
	Copy.variant = Variant
	
	return Copy
end

local function renderDropdown(p1)
	-- upvalues: ReactModule (copy), ChatAutocompleteDropdownModule (copy)
	if p1.props.autocomplete == nil and p1.props.autocompleteOptions == nil then
		return nil
	else
		local Autocomplete = p1.autocomplete
		
		return ReactModule.createElement(ChatAutocompleteDropdownModule, {
			isOpen = Autocomplete.isOpen,
			results = Autocomplete.results,
			selectedIndex = Autocomplete.selectedIndex,
			keyboardIndex = Autocomplete.keyboardIndex,
			renderEntry = Autocomplete.renderEntry,
			anchorRef = p1.barContainerRef,
			onHover = Autocomplete.setSelectedIndex,
			onSelect = p1.onCommitSelection,
			onDismiss = Autocomplete.dismiss
		})
	end
end

local function renderSideChip(p1)
	-- upvalues: ReactModule (copy), ChannelChipModule (copy)
	return ReactModule.createElement(ChannelChipModule, {
		transparency = p1.transparencyValue,
		sideChipText = p1.props.sideChipText,
		showSideChip = p1.props.showSideChip,
		onSideChipActivated = p1.props.onSideChipActivated,
		onAbsoluteSizeChanged = p1.onChannelChipAbsoluteSizeChanged
	})
end

local function renderSendButton(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.IconButton, {
		isCircular = true,
		icon = FoundationModule.Enums.IconName.ArrowMediumUp,
		variant = if p1.isSendDisabled then FoundationModule.Enums.ButtonVariant.Standard else FoundationModule.Enums.ButtonVariant.Emphasis,
		size = FoundationModule.Enums.InputSize.Small,
		isDisabled = p1.isSendDisabled,
		onActivated = p1.onSendActivated
	})
end

local function renderLegacy(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy), renderDropdown (copy), deriveBackgroundStyle (copy), ReactIsModule (copy), renderSideChip (copy), NormalizeFontFaceFunction (copy), FFlagExpChatHidePlaceholderUnderOverlayModule (copy), renderSendButton (copy), fade (copy), getPlaceholderText (copy)
	local Tokens = p1.tokens
	local Props = p1.props
	local TextSize = Props.textSize or Tokens.Typography.CaptionMedium.FontSize
	local HasPrimary = Props.primary ~= nil
	local NoHasPrimary: boolean = not p1.shouldReplaceDisabledContent and (if p1.hasLeadingAction then not p1.isEmpty and (p1.canChat and not HasPrimary) else not HasPrimary)
	local XOffset: number = if p1.showLeadingAction then 36 else 0
	local NewSendButtonContainerWidth: number = if NoHasPrimary or HasPrimary then p1.sendButtonContainerWidth + 6 else 0
	local CreateElementFunction2 = ReactModule.createElement
	local View = FoundationModule.View
	local Data = {
		tag = "auto-y",
		Size = UDim2.new(1, 0, 0, 0),
		ref = p1.barContainerRef
	}
	local Data1 = {
		Dropdown = renderDropdown(p1),
		TrayOverlay = p1.trayOverlay
	}
	local CreateElementFunction5 = ReactModule.createElement
	local View1 = FoundationModule.View
	local Config = { tag = "auto-y", Size = UDim2.fromScale(1, 0) }
	local T = {}
	local CreateElementFunction = ReactModule.createElement
	local View2 = FoundationModule.View
	local Transparency: number = Tokens.Color.Stroke.Default.Transparency
	local TransparencyValue = p1.transparencyValue
	local Data2 = {
		LayoutOrder = 2,
		cornerRadius = UDim.new(0, 20),
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		backgroundStyle = deriveBackgroundStyle(p1.surfaceColor, 0.2, p1.transparencyValue),
		stroke = {
			Color = Tokens.Color.Stroke.Default.Color3,
			Transparency = if ReactIsModule.isBinding(TransparencyValue) then TransparencyValue:map(function(p2): number
				-- upvalues: Transparency (copy)
				return fade(Transparency, p2)
			end) else fade(Transparency, TransparencyValue)
		},
		padding = { right = UDim.new(0, 2) }
	}
	local Data3 = {
		CustomDisabledContent = if p1.shouldReplaceDisabledContent then Props.disabledOverlay else nil,
		LeadingActionContainer = if p1.showLeadingAction then ReactModule.createElement(FoundationModule.View, {
			tag = "position-top-left",
			Size = UDim2.new(0, XOffset, 1, 0)
		}, {
			Layout = ReactModule.createElement("UIListLayout", {
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center
			}),
			Action = p1.leadingAddon
		}) else nil
	}
	local TextContainer = nil
	
	if p1.shouldReplaceDisabledContent then
		TextContainer = nil
	else
		local CreateElementFunction6 = ReactModule.createElement
		local View3 = FoundationModule.View
		local Data4 = {
			tag = "auto-y",
			Position = UDim2.fromOffset(XOffset, 0),
			Size = UDim2.new(1, -(XOffset + NewSendButtonContainerWidth), 0, 0),
			padding = {
				top = UDim.new(0, 10),
				bottom = UDim.new(0, 10),
				left = UDim.new(0, 10),
				right = UDim.new(0, 10)
			}
		}
		local Data5 = {
			SideChip = renderSideChip(p1),
			CenterOverlay = Props.centerOverlay
		}
		local DisabledLabel = nil
		
		if p1.canChat then
			DisabledLabel = nil
		else
			local CreateElementFunction1 = ReactModule.createElement
			local Text = FoundationModule.Text
			local Label = {
				tag = "position-top-right anchor-top-right auto-y text-caption-medium text-wrap text-align-x-left text-align-y-top content-muted",
				Text = Props.disabledChatPlaceholderText or "",
				Size = p1.reserveSize
			}
			local TransparencyValue1: number = p1.transparencyValue
			local MapResult = nil
			
			if ReactIsModule.isBinding(TransparencyValue1) then
				local A = 0.5
				MapResult = TransparencyValue1:map(function(p2): number
					-- upvalues: A (copy)
					return fade(A, p2)
				end)
			else
				MapResult = TransparencyValue1 * 0.5 + 0.5
			end
			Label.TextTransparency = MapResult
			DisabledLabel = CreateElementFunction1(Text, Label)
		end
		Data5.DisabledLabel = DisabledLabel
		local TextBoxContainer = nil
		
		if p1.canChat then
			local CreateElementFunction4 = ReactModule.createElement
			local View4 = FoundationModule.View
			local Data6 = {
				tag = "position-top-right anchor-top-right auto-y",
				Size = p1.reserveSize
			}
			local T1 = {}
			local CreateElementFunction3 = ReactModule.createElement
			local Str = "TextBox"
			local Label = {
				AnchorPoint = Vector2.new(0, 0),
				AutomaticSize = Enum.AutomaticSize.XY,
				BackgroundTransparency = 1,
				ClearTextOnFocus = false,
				MaxVisibleGraphemes = Props.maximumCharacterLimit or -1,
				FontFace = Props.fontFace or NormalizeFontFaceFunction(Tokens.Typography.CaptionMedium.Font),
				PlaceholderText = getPlaceholderText(Props),
				PlaceholderColor3 = p1.placeholderColor,
				Size = UDim2.fromScale(1, 0),
				Text = Props.defaultValue or "",
				TextColor3 = p1.textColor,
				TextSize = TextSize
			}
			local MapResult = nil
			
			if Props.centerOverlay == nil or not Props.centerOverlayTextHidden then
				local TransparencyValue2: number = p1.transparencyValue
				
				if ReactIsModule.isBinding(TransparencyValue2) then
					local B = 0
					MapResult = TransparencyValue2:map(function(p2): number
						-- upvalues: B (copy)
						return fade(B, p2)
					end)
				else
					MapResult = TransparencyValue2 * 1 + 0
				end
			else
				MapResult = 1
			end
			Label.TextTransparency = MapResult
			Label.TextWrapped = true
			Label.TextXAlignment = Enum.TextXAlignment.Left
			Label.TextYAlignment = Enum.TextYAlignment.Top
			Label.TextEditable = Props.enableFocusedWrite ~= false
			Label.ZIndex = 2
			Label[ReactModule.Change.Text] = p1.onTextChanged
			Label[ReactModule.Event.ReturnPressedFromOnScreenKeyboard] = p1.onReturnPressedFromOnScreenKeyboard
			Label[ReactModule.Event.Focused] = p1.onFocused
			Label[ReactModule.Event.FocusLost] = p1.onFocusLost
			Label.ref = p1.textBoxRef
			Label.SelectionImageObject = Props.selectionImageObject
			Label.Selectable = Props.selectionImageObject ~= nil or nil
			T1.TextBox = CreateElementFunction3(Str, Label)
			TextBoxContainer = CreateElementFunction4(View4, Data6, T1)
		else
			TextBoxContainer = nil
		end
		Data5.TextBoxContainer = TextBoxContainer
		TextContainer = CreateElementFunction6(View3, Data4, Data5)
	end
	Data3.TextContainer = TextContainer
	Data3.SendButtonContainer = if NoHasPrimary or HasPrimary then ReactModule.createElement("CanvasGroup", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		GroupTransparency = p1.transparencyValue,
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, p1.sendButtonContainerWidth + 6, 1, 0)
	}, {
		Layout = ReactModule.createElement("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		SendButton = if HasPrimary then Props.primary else renderSendButton(p1)
	}) else nil
	T.InputGroup = CreateElementFunction(View2, Data2, Data3)
	Data1.Container = CreateElementFunction5(View1, Config, T)
	
	return CreateElementFunction2(View, Data, Data1)
end

local function renderComposer(p1)
	-- upvalues: FFlagExpChatComposerTextWrap (copy), ReactModule (copy), FoundationModule (copy), renderDropdown (copy), FFlagExpChatComposerKeepTrayEntryMountedModule (copy), renderSideChip (copy), ReactIsModule (copy), NormalizeFontFaceFunction (copy), FFlagExpChatHidePlaceholderUnderOverlayModule (copy), renderSendButton (copy), getPlaceholderText (copy)
	local Tokens = p1.tokens
	local Props = p1.props
	local FontSize = Tokens.Typography.BodyMedium.FontSize
	local HasPrimary = Props.primary ~= nil
	local NoShouldReplaceDisabledContent = not p1.shouldReplaceDisabledContent
	local NewSendButtonContainerWidth = p1.sendButtonContainerWidth + 6
	local IsTextWrapped: boolean = FFlagExpChatComposerTextWrap and Props.textWrapped == true
	local CreateElementFunction4 = ReactModule.createElement
	local View = FoundationModule.View
	local Data = { tag = "size-full-0 auto-y", ref = p1.barContainerRef }
	local Data1 = {
		Dropdown = renderDropdown(p1),
		TrayOverlay = p1.trayOverlay
	}
	local CreateElementFunction3 = ReactModule.createElement
	local View1 = FoundationModule.View
	local Config = { tag = "row align-y-center gap-small size-full-0 auto-y" }
	local Data2 = {
		LeadingButton = if FFlagExpChatComposerKeepTrayEntryMountedModule then if p1.hasLeadingAction then ReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 1,
			tag = "auto-xy",
			Visible = p1.showLeadingAction
		}, { Action = p1.leadingAddon }) else nil elseif p1.showLeadingAction then ReactModule.createElement(FoundationModule.View, { LayoutOrder = 1, tag = "auto-xy" }, { Action = p1.leadingAddon }) else nil
	}
	local CreateElementFunction2 = ReactModule.createElement
	local View2 = FoundationModule.View
	local Data3 = {
		LayoutOrder = 2,
		tag = "grow size-0 auto-y",
		cornerRadius = UDim.new(0, if IsTextWrapped then 20 else Tokens.Radius.Circle),
		backgroundStyle = p1.pillBackgroundStyle,
		stroke = p1.pillStroke,
		sizeConstraint = { MinSize = Vector2.new(0, 40) },
		padding = { right = UDim.new(0, 4) }
	}
	local Data4 = {
		CustomDisabledContent = if p1.shouldReplaceDisabledContent then Props.disabledOverlay else nil
	}
	local TextContainer = nil
	
	if p1.shouldReplaceDisabledContent then
		TextContainer = nil
	else
		local CreateElementFunction = ReactModule.createElement
		local View3 = FoundationModule.View
		local Data5 = {
			tag = "auto-y",
			ClipsDescendants = true,
			AnchorPoint = if IsTextWrapped then Vector2.new(0, 0) else Vector2.new(0, 0.5),
			Position = if IsTextWrapped then UDim2.fromScale(0, 0) else UDim2.fromScale(0, 0.5),
			Size = UDim2.new(1, -NewSendButtonContainerWidth, 0, 0),
			padding = {
				left = UDim.new(0, 16),
				right = UDim.new(0, 4),
				top = UDim.new(0, 10),
				bottom = UDim.new(0, 10)
			}
		}
		local Data6 = {
			SideChip = renderSideChip(p1),
			CenterOverlay = Props.centerOverlay
		}
		local DisabledLabel = nil
		
		if p1.canChat then
			DisabledLabel = nil
		else
			local CreateElementFunction1 = ReactModule.createElement
			local Text = FoundationModule.Text
			local Label = {
				tag = "position-top-right anchor-top-right auto-y text-body-medium text-align-x-left text-truncate-end content-muted",
				Text = Props.disabledChatPlaceholderText or "",
				Size = p1.reserveSize
			}
			local TransparencyValue: number = p1.transparencyValue
			local MapResult = nil
			
			if ReactIsModule.isBinding(TransparencyValue) then
				local A = 0.5
				MapResult = TransparencyValue:map(function(p2): number
					-- upvalues: A (copy)
					return fade(A, p2)
				end)
			else
				MapResult = TransparencyValue * 0.5 + 0.5
			end
			Label.TextTransparency = MapResult
			DisabledLabel = CreateElementFunction1(Text, Label)
		end
		Data6.DisabledLabel = DisabledLabel
		Data6.TextBoxContainer = if p1.canChat then ReactModule.createElement(FoundationModule.View, {
			tag = "position-top-right anchor-top-right auto-y clip",
			Size = p1.reserveSize
		}, {
			TextBox = ReactModule.createElement("TextBox", {
				AnchorPoint = Vector2.new(0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ClearTextOnFocus = false,
				MaxVisibleGraphemes = Props.maximumCharacterLimit or -1,
				FontFace = Props.fontFace or NormalizeFontFaceFunction(Tokens.Typography.BodyMedium.Font),
				PlaceholderText = getPlaceholderText(Props),
				PlaceholderColor3 = p1.composerPlaceholderColor,
				Size = if IsTextWrapped then UDim2.new(1, 0, 0, 20) else UDim2.fromScale(1, 0),
				Text = Props.defaultValue or "",
				TextColor3 = p1.textColor,
				TextSize = FontSize,
				TextTransparency = if Props.centerOverlay == nil or not Props.centerOverlayTextHidden then p1.textTransparency else 1,
				TextWrapped = IsTextWrapped,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextEditable = Props.enableFocusedWrite ~= false,
				ZIndex = 2,
				[ReactModule.Change.Text] = p1.onTextChanged,
				[ReactModule.Event.ReturnPressedFromOnScreenKeyboard] = p1.onReturnPressedFromOnScreenKeyboard,
				[ReactModule.Event.Focused] = p1.onFocused,
				[ReactModule.Event.FocusLost] = p1.onFocusLost,
				ref = p1.textBoxRef,
				SelectionImageObject = Props.selectionImageObject,
				Selectable = Props.selectionImageObject ~= nil or nil
			})
		}) else nil
		TextContainer = CreateElementFunction(View3, Data5, Data6)
	end
	Data4.TextContainer = TextContainer
	Data4.SendButtonContainer = if NoShouldReplaceDisabledContent then ReactModule.createElement("CanvasGroup", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		GroupTransparency = p1.pillTransparency,
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, 0, 1, 0)
	}, {
		Layout = ReactModule.createElement("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		SendButton = if HasPrimary then Props.primary else renderSendButton(p1)
	}) else nil
	Data2.InputGroup = CreateElementFunction2(View2, Data3, Data4)
	Data1.Container = CreateElementFunction3(View1, Config, Data2)
	
	return CreateElementFunction4(View, Data, Data1)
end

return ReactModule.memo(function(Props)
	-- upvalues: FoundationModule (copy), ReactModule (copy), ReactIsModule (copy), deriveBackgroundStyle (copy), deriveTransparency (copy), UseChatAutocompleteEngineModule (copy), FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule (copy), FFlagExpChatAutocompleteResyncKeyboardOnPickModule (copy), UseAutocompleteSourcesModule (copy), FFlagExpChatComposerReportFocusAfterPickModule (copy), FFlagChatInputBarGuardInvalidUtf8 (copy), GetTextLengthIfValidUtf8Module (copy), UseExpressionTrayModule (copy), ExpressionTrayViewModule (copy), FFlagExpChatComposerKeepTrayEntryOnDisabledOverlayModule (copy), FFlagExpChatComposerKeepTrayEntryMountedModule (copy), renderComposer (copy), renderLegacy (copy), withVariant (copy), fade (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local ThemedColors = Props.themedColors
	local SurfaceColor3 = if ThemedColors then UseTokensResult.Color.Surface.Surface_100.Color3 else UseTokensResult.DarkMode.Surface.Surface_100.Color3
	local MutedColor3 = if ThemedColors then UseTokensResult.Color.Content.Muted.Color3 else UseTokensResult.DarkMode.Content.Muted.Color3
	local EmphasisColor3 = if ThemedColors then UseTokensResult.Color.Content.Emphasis.Color3 else UseTokensResult.DarkMode.Content.Emphasis.Color3
	local DefaultColor3 = if ThemedColors then UseTokensResult.Color.Content.Default.Color3 else UseTokensResult.DarkMode.Content.Default.Color3
	local OnChangeFunction = Props.onChange
	local OnSendFunction = Props.onSend
	local CanLocalUserChat = Props.canLocalUserChat
	local TransparencyValue = Props.transparencyValue or 0
	local MaximumCharacterLimit = Props.maximumCharacterLimit
	local HasDisabledOverlay: boolean = not CanLocalUserChat and Props.disabledOverlay ~= nil
	local PillStrokeStyle = Props.pillStrokeStyle
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CanLocalUserChat (copy), PillStrokeStyle (copy), TransparencyValue (copy), ReactIsModule (upval)
		if CanLocalUserChat or PillStrokeStyle ~= nil then
			return TransparencyValue
		elseif ReactIsModule.isBinding(TransparencyValue) then
			local A = 0.5
			
			return (TransparencyValue:map(function(p1): number
				-- upvalues: A (copy)
				return fade(A, p1)
			end))
		else
			return TransparencyValue * 0.5 + 0.5
		end
	end, { CanLocalUserChat, TransparencyValue, PillStrokeStyle })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: deriveBackgroundStyle (upval), SurfaceColor3 (copy), UseMemoResult (copy)
		return deriveBackgroundStyle(SurfaceColor3, 0.2, UseMemoResult)
	end, { SurfaceColor3, UseMemoResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: PillStrokeStyle (copy), TransparencyValue (copy), ReactIsModule (upval), UseTokensResult (copy), UseMemoResult (copy), fade (upval)
		if PillStrokeStyle then
			local Transparency = PillStrokeStyle.Transparency or 0
			
			return {
				Color = PillStrokeStyle.Color3,
				Transparency = if ReactIsModule.isBinding(TransparencyValue) then TransparencyValue:map(function(p1): number
					-- upvalues: Transparency (copy)
					return fade(Transparency, p1)
				end) else fade(Transparency, TransparencyValue)
			}
		else
			local Transparency1: number = UseTokensResult.Color.Stroke.Default.Transparency
			
			return {
				Color = UseTokensResult.Color.Stroke.Default.Color3,
				Transparency = if ReactIsModule.isBinding(UseMemoResult) then UseMemoResult:map(function(p1): number
					-- upvalues: Transparency1 (copy)
					return fade(Transparency1, p1)
				end) else fade(Transparency1, UseMemoResult)
			}
		end
	end, {
		UseTokensResult,
		UseMemoResult,
		PillStrokeStyle,
		TransparencyValue
	})
	local UseMemoResult3 = ReactModule.useMemo(function()
		-- upvalues: deriveTransparency (upval), TransparencyValue (copy)
		return deriveTransparency(0, TransparencyValue)
	end, { TransparencyValue })
	local UseRefResult = ReactModule.useRef(nil)
	local TextBoxRef = Props.textBoxRef or UseRefResult
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseChatAutocompleteEngineModuleResult = UseChatAutocompleteEngineModule(TextBoxRef, Props.autocomplete, if FFlagExpChatLegacyAutocompleteReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule then Props.onFocusGained else nil)
	local UseAutocompleteSourcesModuleResult = UseAutocompleteSourcesModule(TextBoxRef, Props.autocompleteOptions, nil, if FFlagExpChatComposerReportFocusAfterPickModule or FFlagExpChatAutocompleteResyncKeyboardOnPickModule then Props.onFocusGained else nil)
	local UseChatAutocompleteEngineModuleResult1 = if Props.autocompleteOptions == nil then UseChatAutocompleteEngineModuleResult else UseAutocompleteSourcesModuleResult
	local UseRefResult11 = ReactModule.useRef(Props.defaultValue or "")
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): boolean
		-- upvalues: Props (copy)
		return (Props.defaultValue or "") == ""
	end)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy)
		UseBindingResult2(Frame.AbsoluteSize.X)
	end, {})
	local Size200 = UseTokensResult.Size.Size_200
	local IsComposerLayout = Props.composerLayout == true
	local UseMemoResult4 = ReactModule.useMemo(function()
		-- upvalues: IsComposerLayout (copy), UseBindingResult (copy), Size200 (copy)
		if IsComposerLayout then
			return UseBindingResult:map(function(A: number): UDim2
				-- upvalues: Size200 (upval)
				return UDim2.new(1, -(if A > 0 then A + Size200 else 0), 0, 0)
			end)
		else
			return UseBindingResult:map(function(p1): UDim2
				-- upvalues: Size200 (upval)
				return UDim2.new(1, -(p1 + Size200), 0, 0)
			end)
		end
	end, { UseBindingResult, Size200, IsComposerLayout })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: TextBoxRef (copy), OnSendFunction (copy), UseStateResult2 (copy)
		local Current = TextBoxRef.current
		local Text = if Current then Current.Text else ""
		
		if Text == "" then return end
		OnSendFunction(Text)
		
		if Current then
			Current.Text = ""
		end
		UseStateResult2(true)
	end, { OnSendFunction, TextBoxRef })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: TextBoxRef (copy)
		local Current = TextBoxRef.current
		
		if Current then
			Current:ReleaseFocus(true)
		end
	end, { TextBoxRef })
	local UseResult3 = ReactModule.useCallback(function(p1)
		-- upvalues: MaximumCharacterLimit (copy), FFlagChatInputBarGuardInvalidUtf8 (upval), GetTextLengthIfValidUtf8Module (upval), UseRefResult11 (copy), UseStateResult2 (copy), OnChangeFunction (copy), UseChatAutocompleteEngineModuleResult1 (copy)
		local Text = p1.Text
		
		if MaximumCharacterLimit ~= nil then
			if FFlagChatInputBarGuardInvalidUtf8 then
				local TextLengthIfValidUtf8Module = GetTextLengthIfValidUtf8Module(Text)
				
				if TextLengthIfValidUtf8Module ~= nil then
					if MaximumCharacterLimit < TextLengthIfValidUtf8Module then
						p1.Text = UseRefResult11.current
						
						return
					end
					UseRefResult11.current = Text
				end
			else
				local NfcnormalizeResult = utf8.nfcnormalize(Text)
				
				if MaximumCharacterLimit < (utf8.len(NfcnormalizeResult) or #NfcnormalizeResult) then
					p1.Text = UseRefResult11.current
					
					return
				end
				UseRefResult11.current = Text
			end
		end
		UseStateResult2(Text == "")
		
		if OnChangeFunction then
			OnChangeFunction(Text)
		end
		UseChatAutocompleteEngineModuleResult1.onTextChanged(Text)
	end, {
		OnChangeFunction,
		MaximumCharacterLimit,
		UseChatAutocompleteEngineModuleResult1.onTextChanged
	})
	local UseResult4 = ReactModule.useCallback(function()
		-- upvalues: Props (copy)
		if Props.onFocusGained then
			Props.onFocusGained()
		end
	end, { Props.onFocusGained })
	local UseResult5 = ReactModule.useCallback(function(p1)
		-- upvalues: Props (copy), UseStateResult2 (copy)
		if Props.autocompleteOptions ~= nil then
			UseStateResult2(p1.Text == "")
		end
	end, { Props.autocompleteOptions })
	local UseResult6 = ReactModule.useCallback(function(p1)
		-- upvalues: UseChatAutocompleteEngineModuleResult1 (copy), TextBoxRef (copy), UseResult5 (copy)
		UseChatAutocompleteEngineModuleResult1.commitSelection(p1)
		local Current = TextBoxRef.current
		
		if Current ~= nil then
			UseResult5(Current)
		end
	end, {
		UseChatAutocompleteEngineModuleResult1.commitSelection,
		TextBoxRef,
		UseResult5
	})
	local UseResult7 = ReactModule.useCallback(function(_, p1)
		-- upvalues: TextBoxRef (copy), UseChatAutocompleteEngineModuleResult1 (copy), UseResult5 (copy), UseResult1 (copy), Props (copy)
		local Current = TextBoxRef.current
		
		if Current and UseChatAutocompleteEngineModuleResult1.interceptSend(Current, p1) then
			UseResult5(Current)
		elseif p1 then
			UseResult1()
		end
		if Props.onFocusLost then
			Props.onFocusLost()
		end
	end, {
		UseResult1,
		Props.onFocusLost,
		TextBoxRef,
		UseChatAutocompleteEngineModuleResult1.interceptSend,
		UseResult5
	})
	ReactModule.useEffect(function()
		-- upvalues: CanLocalUserChat (copy), UseStateResult2 (copy)
		if not CanLocalUserChat then
			UseStateResult2(true)
		end
	end, { CanLocalUserChat })
	local UseExpressionTrayModuleResult = UseExpressionTrayModule(Props.expressionTray)
	local v1 = nil
	local TrayOverlay = nil
	
	if UseExpressionTrayModuleResult ~= nil and UseExpressionTrayModuleResult.isVisible then
		local CreateElementFunction = ReactModule.createElement
		v1 = CreateElementFunction(ExpressionTrayViewModule, withVariant(UseExpressionTrayModuleResult, "entry"))
		local CreateElementFunction1 = ReactModule.createElement
		TrayOverlay = CreateElementFunction1(ExpressionTrayViewModule, withVariant(UseExpressionTrayModuleResult, "overlay"))
	end
	local LeftAddon = if v1 == nil then Props.leftAddon else v1
	local HasLeftAddon = LeftAddon ~= nil
	local NoHasDisabledOverlay: boolean = if FFlagExpChatComposerKeepTrayEntryOnDisabledOverlayModule then HasLeftAddon and (UseStateResult and (v1 ~= nil or not HasDisabledOverlay)) else HasLeftAddon and (UseStateResult and not HasDisabledOverlay)
	
	if FFlagExpChatComposerKeepTrayEntryMountedModule then
		local NoNoHasDisabledOverlay: boolean = Props.composerLayout == true and (UseExpressionTrayModuleResult ~= nil and (UseExpressionTrayModuleResult.isOpen and not NoHasDisabledOverlay))
		local OnPressedOutside = if UseExpressionTrayModuleResult == nil then nil else UseExpressionTrayModuleResult.onPressedOutside
		ReactModule.useEffect(function()
			-- upvalues: NoNoHasDisabledOverlay (copy), OnPressedOutside (copy)
			if NoNoHasDisabledOverlay and OnPressedOutside ~= nil then
				OnPressedOutside()
			end
		end, { NoNoHasDisabledOverlay, OnPressedOutside })
	end
	assert(Props.autocomplete == nil or Props.autocompleteOptions == nil, "Pass autocomplete or autocompleteOptions, not both")
	local Data = {
		sendButtonContainerWidth = 30,
		tokens = UseTokensResult,
		props = Props,
		leadingAddon = LeftAddon,
		trayOverlay = TrayOverlay,
		canChat = CanLocalUserChat,
		isEmpty = UseStateResult,
		isSendDisabled = UseStateResult or not CanLocalUserChat,
		hasLeadingAction = HasLeftAddon,
		showLeadingAction = NoHasDisabledOverlay,
		shouldReplaceDisabledContent = HasDisabledOverlay,
		transparencyValue = TransparencyValue,
		textColor = EmphasisColor3,
		surfaceColor = SurfaceColor3,
		placeholderColor = MutedColor3,
		composerPlaceholderColor = DefaultColor3,
		pillTransparency = UseMemoResult,
		pillBackgroundStyle = UseMemoResult1,
		pillStroke = UseMemoResult2,
		textTransparency = UseMemoResult3,
		textBoxRef = TextBoxRef,
		barContainerRef = UseRefResult1,
		reserveSize = UseMemoResult4,
		autocomplete = UseChatAutocompleteEngineModuleResult1,
		onChannelChipAbsoluteSizeChanged = UseResult,
		onSendActivated = UseResult1,
		onCommitSelection = UseResult6,
		onReturnPressedFromOnScreenKeyboard = UseResult2,
		onTextChanged = UseResult3,
		onFocused = UseResult4,
		onFocusLost = UseResult7
	}
	
	if Props.composerLayout == true then
		return renderComposer(Data)
	else
		return renderLegacy(Data)
	end
end)