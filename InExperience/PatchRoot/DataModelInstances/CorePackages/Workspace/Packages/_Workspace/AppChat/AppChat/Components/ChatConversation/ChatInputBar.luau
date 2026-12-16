local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local Text = require(Parent.AppCommonLib).Text
local BuilderIconsModule = require(Parent.BuilderIcons)
local UseStyleFunction = require(Parent.UIBlox).Core.Style.useStyle
local IsKeyCodePressedModule = require(AppChat.Components.ChatConversation.Utils.isKeyCodePressed)
local Default = require(Parent.LoggingProtocol).default
local CryoModule = require(Parent.Cryo)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = require(Parent.FocusNavigationUtils).FocusNavigationEventNameEnum
local CallbackInputBox = require(AppChat.SocialLibraries).Components.CallbackInputBox
local ChatInputBoxDisabledModule = require(script.Parent.ChatInputBoxDisabled)
local IsMessageValidModule = require(script.Parent.isMessageValid)
local GetChatInputBarDiameterModule = require(script.Parent.Utils.getChatInputBarDiameter)
local UseKeystrokeCollectionModule = require(script.Parent.Hooks.useKeystrokeCollection)
local UseInputConnectionsModule = require(script.Parent.Hooks.useInputConnections)
local UseChatPagePaddingModule = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local UseIsSpatialFunction = require(Parent.Responsive).useIsSpatial
local SendButtonClickActionResultModule = require(AppChat.Analytics.Enums.SendButtonClickActionResult)
local FFlagAppChatConsoleFocusFixesModule = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatScrollToLatestMotionModule = require(AppChat.Flags.FFlagAppChatScrollToLatestMotion)
local UseChatWideModeFocusModule = require(AppChat.Contexts.ChatWideModeFocus.useChatWideModeFocus)
local config = {
	initialInputText = "",
	placeholderText = "Write a message",
	inputBarDisabledText = "Chat Disabled",
	inputBarRef = nil,
	inputBoxRef = nil,
	LayoutOrder = 0,
	maxKeystrokeDataLength = 200,
	isDisabled = false,
	disabledEndTimestampDisplay = nil,
	textChangedFallback = false,
	moreMenuEnabled = false,
	userInputService = UserInputService,
	onDisabledInputBarActivated = function() end,
	maxCharacterLength = require(script.Parent.MessageCharacterLimit),
	onHeightChanged = function(_) end,
	onPositionChanged = function(_) end,
	onFocusLost = function() end,
	onSendBtnClicked = function(_) end,
	onSendChat = function(_) end,
	onTextChanged = function(_) end,
	eventLoggingFunc = Default.logRobloxTelemetryEvent
}
local TEXTMEASUREMENTLIMIT = require(AppChat.Constants).ChatInputBar.TEXT_MEASUREMENT_LIMIT

local function _(p1: number, p2, p3, p4)
	-- upvalues: TEXTMEASUREMENTLIMIT (copy), GetTextSizeFunction (copy)
	return GetTextSizeFunction(string.rep("A\n", p1 - 1), p3, p2, (Vector2.new(p4 or TEXTMEASUREMENTLIMIT, TEXTMEASUREMENTLIMIT))).Y
end

return ReactModule.memo(function(p1)
	-- upvalues: CryoModule (copy), config (copy), ReactModule (copy), ReactFocusNavigationModule (copy), FocusNavigationEventNameEnum (copy), UserInputService (copy), UseChatPagePaddingModule (copy), FFlagAppChatConsoleFocusFixesModule (copy), UseChatWideModeFocusModule (copy), FoundationModule (copy), UseStyleFunction (copy), TEXTMEASUREMENTLIMIT (copy), GetTextSizeFunction (copy), FFlagAppChatScrollToLatestMotionModule (copy), GetChatInputBarDiameterModule (copy), UseKeystrokeCollectionModule (copy), IsMessageValidModule (copy), Text (copy), SendButtonClickActionResultModule (copy), IsKeyCodePressedModule (copy), UseInputConnectionsModule (copy), UseIsSpatialFunction (copy), ChatInputBoxDisabledModule (copy), CallbackInputBox (copy), BuilderIconsModule (copy)
	local UnionResult = CryoModule.Dictionary.union(config, p1)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local InputBoxRef = UnionResult.inputBoxRef or UseRefResult
	local InputBarRef = UnionResult.inputBarRef or UseRefResult1
	local UseRefResult3 = ReactModule.useRef(Enum.KeyCode.None)
	local Bubble = ReactFocusNavigationModule.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, function(p2)
		-- upvalues: UseRefResult3 (copy)
		if p2.eventData and UseRefResult3.current == p2.eventData.KeyCode then
			p2:cancel()
			UseRefResult3.current = Enum.KeyCode.None
		end
	end, "Bubble", InputBarRef)
	local UseRefResult31 = ReactModule.useRef(UnionResult.initialInputText or "")
	local UseRefResult4 = ReactModule.useRef(false)
	local UseRefResult5 = ReactModule.useRef(UnionResult.textChangedFallback or not UserInputService.KeyboardEnabled)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(UseRefResult31.current ~= "")
	UseChatPagePaddingModule()
	local UseChatWideModeFocusModuleResult = if FFlagAppChatConsoleFocusFixesModule then UseChatWideModeFocusModule() else nil
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseStyleResult = UseStyleFunction()
	local BodyLargeFont = UseTokensResult.Typography.BodyLarge.Font
	local ScaledBaseSize = UseStyleResult.Font.BaseSize * UseStyleResult.Font.Body.RelativeSize
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: BodyLargeFont (copy), ScaledBaseSize (copy), UseStateResult (copy), TEXTMEASUREMENTLIMIT (upval), GetTextSizeFunction (upval)
		return GetTextSizeFunction(string.rep("A\n", 3), ScaledBaseSize, BodyLargeFont, (Vector2.new(UseStateResult or TEXTMEASUREMENTLIMIT, TEXTMEASUREMENTLIMIT))).Y
	end, { BodyLargeFont, ScaledBaseSize, UseStateResult })
	local ChatInputBarDiameterModule = if FFlagAppChatScrollToLatestMotionModule then GetChatInputBarDiameterModule(BodyLargeFont, ScaledBaseSize) else ReactModule.useMemo(function()
		-- upvalues: ScaledBaseSize (copy), BodyLargeFont (copy), TEXTMEASUREMENTLIMIT (upval), GetTextSizeFunction (upval)
		return ScaledBaseSize + GetTextSizeFunction(string.rep("A\n", 0), ScaledBaseSize, BodyLargeFont, (Vector2.new(TEXTMEASUREMENTLIMIT, TEXTMEASUREMENTLIMIT))).Y
	end, { BodyLargeFont, ScaledBaseSize })
	local UseKeystrokeCollectionModuleResult = UseKeystrokeCollectionModule({
		eventLoggingFunc = UnionResult.eventLoggingFunc,
		maxKeystrokeDataLength = UnionResult.maxKeystrokeDataLength
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult31 (copy), IsMessageValidModule (upval), UnionResult (copy)
		return UseRefResult31.current and IsMessageValidModule(UseRefResult31.current, UnionResult.maxCharacterLength)
	end, { UnionResult.maxCharacterLength })
	local UseContextResult = ReactModule.useContext(ReactFocusNavigationModule.FocusNavigationContext)
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult31 (copy), InputBoxRef (copy), Text (upval), SendButtonClickActionResultModule (upval), UseResult (copy), IsMessageValidModule (upval), UnionResult (copy), UseContextResult (copy), UseRefResult2 (copy), InputBarRef (copy), UseBindingResult2 (copy), UseKeystrokeCollectionModuleResult (copy)
		local TrimResult = Text.Trim(if InputBoxRef.current then InputBoxRef.current.Text or "" else UseRefResult31.current)
		local _ = SendButtonClickActionResultModule.None
		local MessageInvalid = nil
		
		if UseResult() and IsMessageValidModule(TrimResult, UnionResult.maxCharacterLength) then
			if InputBoxRef.current then
				InputBoxRef.current.Text = ""
			end
			if UseContextResult and UseContextResult.focusedGuiObject:getValue() == UseRefResult2.current then
				UseContextResult:focusGuiObject(InputBarRef.current, false)
			end
			UseRefResult31.current = ""
			UseBindingResult2(false)
			
			if TrimResult == "/shrug" then
				UnionResult.onSendChat("¯\\_(ツ)_/¯")
			else
				UnionResult.onSendChat(TrimResult)
			end
			MessageInvalid = SendButtonClickActionResultModule.WillSend
		else
			MessageInvalid = if UseResult() then SendButtonClickActionResultModule.MessageInvalid else SendButtonClickActionResultModule.ButtonInactive
		end
		UnionResult.onSendBtnClicked(MessageInvalid)
		UseKeystrokeCollectionModuleResult.sendKeystrokeEventOnSend()
	end, {
		UseResult,
		UnionResult.onSendChat,
		UnionResult.onSendBtnClicked,
		UseKeystrokeCollectionModuleResult.sendKeystrokeEventOnSend,
		UseContextResult
	})
	local UseInputConnectionsModuleResult = UseInputConnectionsModule({
		userInputService = UnionResult.userInputService,
		onInputBegan = ReactModule.useCallback(function(Input, _)
			-- upvalues: UseKeystrokeCollectionModuleResult (copy), UseRefResult5 (copy), IsKeyCodePressedModule (upval), UnionResult (copy), UseResult1 (copy)
			if UseKeystrokeCollectionModuleResult and not UseRefResult5.current and Input.UserInputType == Enum.UserInputType.Keyboard then
				UseKeystrokeCollectionModuleResult.recordKeystroke(true, Input.KeyCode)
			end
			if IsKeyCodePressedModule({ Input }, Enum.KeyCode.Return, Enum.KeyCode.KeypadEnter) and not IsKeyCodePressedModule(UnionResult.userInputService:GetKeysPressed(), Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift) then
				UseResult1()
			end
		end, {
			UnionResult.userInputService,
			UseKeystrokeCollectionModuleResult.recordKeystroke,
			UseKeystrokeCollectionModuleResult.sendKeystrokeEventOnSend,
			UseResult1
		}),
		onInputEnded = ReactModule.useCallback(function(Input, _)
			-- upvalues: UseKeystrokeCollectionModuleResult (copy), UseRefResult5 (copy)
			if UseKeystrokeCollectionModuleResult and not UseRefResult5.current and Input.UserInputType == Enum.UserInputType.Keyboard then
				UseKeystrokeCollectionModuleResult.recordKeystroke(false, Input.KeyCode)
			end
		end, { UseKeystrokeCollectionModuleResult.recordKeystroke }),
		onFocusLost = UnionResult.onFocusLost
	})
	local UseResult2 = ReactModule.useCallback(function(p2, X)
		-- upvalues: TEXTMEASUREMENTLIMIT (upval), GetTextSizeFunction (upval), ScaledBaseSize (copy), UseTokensResult (copy), UseMemoResult (copy), UnionResult (copy)
		local NewScaledBaseSize = ScaledBaseSize + math.min(GetTextSizeFunction(p2, ScaledBaseSize, UseTokensResult.Typography.BodyLarge.Font, (Vector2.new(X, TEXTMEASUREMENTLIMIT))).Y, UseMemoResult)
		
		if UnionResult.onHeightChanged then
			UnionResult.onHeightChanged(NewScaledBaseSize)
		end
		return NewScaledBaseSize
	end, {
		UseTokensResult,
		UseMemoResult,
		UnionResult.onHeightChanged,
		BodyLargeFont,
		ScaledBaseSize
	})
	local UseResult3 = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult4 (copy), UseRefResult31 (copy), UseBindingResult2 (copy), UseStateResult2_2 (copy), UseResult (copy), UseKeystrokeCollectionModuleResult (copy), UseRefResult5 (copy), UseResult2 (copy), UseStateResult (copy), UseStateResult2_1 (copy), UnionResult (copy)
		if not UseRefResult4.current then return end
		UseRefResult31.current = Current
		UseBindingResult2(Current ~= "")
		UseStateResult2_2(UseResult())
		
		if UseKeystrokeCollectionModuleResult and UseRefResult5.current then
			UseKeystrokeCollectionModuleResult.recordTextChange(Current)
		end
		UseStateResult2_1((UseResult2(Current, UseStateResult)))
		
		if UnionResult.onTextChanged then
			UnionResult.onTextChanged(Current)
		end
	end, {
		UseKeystrokeCollectionModuleResult.recordTextChange,
		UseResult2,
		UnionResult.onTextChanged,
		UseStateResult
	})
	local UseResult4 = ReactModule.useCallback(function(Frame: Frame)
		-- upvalues: UseResult2 (copy), UseRefResult31 (copy), UseStateResult2 (copy), UseStateResult2_1 (copy)
		local UseResultResult = UseResult2(UseRefResult31.current, Frame.AbsoluteSize.X)
		UseStateResult2(Frame.AbsoluteSize.X)
		UseStateResult2_1(UseResultResult)
	end, { UseResult2 })
	local UseResult5 = ReactModule.useCallback(function()
		-- upvalues: InputBoxRef (copy)
		if InputBoxRef.current then
			InputBoxRef.current:CaptureFocus()
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult4 (copy), UnionResult (copy)
		UseRefResult4.current = true
		
		return function()
			-- upvalues: UseRefResult4 (upval), UnionResult (upval)
			UseRefResult4.current = false
			
			if UnionResult.onHeightChanged then
				UnionResult.onHeightChanged(0)
			end
		end
	end, { UnionResult.onHeightChanged })
	ReactModule.useEffect(function()
		-- upvalues: InputBoxRef (copy), UseRefResult3 (copy)
		local Connection = nil
		
		if InputBoxRef and InputBoxRef.current then
			InputBoxRef.current.Selectable = false
			Connection = InputBoxRef.current.FocusLost:Connect(function(_, CauseInput)
				-- upvalues: UseRefResult3 (upval)
				UseRefResult3.current = if CauseInput then CauseInput.KeyCode else Enum.KeyCode.None
			end)
		end
		return function()
			-- upvalues: Connection (ref)
			if Connection then
				Connection:Disconnect()
			end
		end
	end, {})
	local MoreMenuEnabled = UnionResult.moreMenuEnabled
	local UseIsSpatialResult = UseIsSpatialFunction()
	local YOffset = if UseStateResult1 == 0 then UseResult2(UseRefResult31.current, UseStateResult) else UseStateResult1
	local IsDisabled = UnionResult.isDisabled
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = {
			["padding-x-xlarge"] = not MoreMenuEnabled,
			fill = MoreMenuEnabled
		},
		Size = UDim2.new(if MoreMenuEnabled then 0 else 1, 0, 0, YOffset),
		LayoutOrder = UnionResult.LayoutOrder,
		onAbsolutePositionChanged = UnionResult.onPositionChanged
	}, {
		inputBar = ReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 1,
			tag = {
				["row size-full"] = true,
				["stroke-emphasis stroke-thick"] = not IsDisabled,
				["stroke-alert"] = IsDisabled
			},
			onActivated = UseResult5,
			ref = Bubble,
			cornerRadius = UDim.new(0, ChatInputBarDiameterModule / 2),
			selection = {
				Selectable = true,
				NextSelectionRight = UseRefResult2,
				NextSelectionLeft = if FFlagAppChatConsoleFocusFixesModule and UseChatWideModeFocusModuleResult then UseChatWideModeFocusModuleResult.conversationListRef else nil
			},
			cursor = {
				offset = 0,
				radius = UDim.new(0, ChatInputBarDiameterModule / 2)
			}
		}, {
			inputBoxWrapper = ReactModule.createElement(FoundationModule.View, {
				tag = "size-0-full fill padding-left-large",
				LayoutOrder = 1,
				padding = {
					top = UDim.new(0, ScaledBaseSize / 2),
					bottom = UDim.new(0, ScaledBaseSize / 2)
				}
			}, {
				inputBox = if IsDisabled then ReactModule.createElement(ChatInputBoxDisabledModule, {
					bodyText = UnionResult.inputBarDisabledText,
					font = BodyLargeFont,
					contentSize = ScaledBaseSize,
					endTimestamp = UnionResult.disabledEndTimestampDisplay,
					onActivated = UnionResult.onDisabledInputBarActivated
				}) else ReactModule.createElement(CallbackInputBox, {
					initialInputText = UnionResult.initialInputText,
					inputTextFont = BodyLargeFont,
					inputTextColor3 = UseStyleResult.Theme.TextEmphasis.Color,
					inputTextSize = ScaledBaseSize,
					inputTextXAlignment = Enum.TextXAlignment.Left,
					inputTextYAlignment = Enum.TextYAlignment.Center,
					placeholderText = UnionResult.placeholderText,
					placeholderTextColor3 = UseStyleResult.Theme.TextMuted.Color,
					placeholderTextTransparency = UseStyleResult.Theme.TextMuted.Transparency,
					clipsDescendants = false,
					multiLine = not UseIsSpatialResult,
					manualFocusRelease = true,
					textWrapped = true,
					focusChangedCallback = UseInputConnectionsModuleResult.focusChanged,
					clearButtonDisabled = true,
					clearButtonSize = 0,
					textChangedCallback = UseResult3,
					[ReactModule.Change.AbsoluteSize] = UseResult4,
					inputBoxRef = InputBoxRef,
					returnPressedFromOnScreenKeyboardCallback = if UseIsSpatialResult then UseResult1 else nil
				})
			}),
			sendButtonColumn = ReactModule.createElement(FoundationModule.View, {
				tag = "col size-0-full auto-x align-y-bottom",
				LayoutOrder = 2,
				Visible = UseBindingResult
			}, {
				sendButtonWrapper = ReactModule.createElement(FoundationModule.View, {
					tag = "col flex-around padding-small",
					Size = UDim2.new(0, ChatInputBarDiameterModule, 0, ChatInputBarDiameterModule)
				}, {
					sendButton = ReactModule.createElement(FoundationModule.View, {
						tag = {
							["col radius-circle flex-around"] = true,
							["bg-action-emphasis"] = UseStateResult3,
							["bg-action-standard"] = not UseStateResult3
						},
						Size = UDim2.new(0, ChatInputBarDiameterModule - UseTokensResult.Padding.Small, 0, ChatInputBarDiameterModule - UseTokensResult.Padding.Small),
						isDisabled = not UseStateResult3,
						onActivated = UseResult1,
						selection = { Selectable = true, NextSelectionLeft = InputBarRef },
						cursor = {
							radius = UDim.new(0, ChatInputBarDiameterModule / 2),
							offset = UseTokensResult.Padding.Small / 2
						},
						ref = UseRefResult2
					}, {
						sendButtonIcon = ReactModule.createElement(FoundationModule.Icon, {
							style = UseTokensResult.Color.ActionEmphasis.Foreground,
							size = FoundationModule.Enums.IconSize.Small,
							name = BuilderIconsModule.Icon.ArrowLargeUp
						})
					})
				})
			})
		})
	})
end)