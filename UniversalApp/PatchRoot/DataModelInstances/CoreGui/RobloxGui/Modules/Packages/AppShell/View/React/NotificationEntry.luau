local Parent = script:FindFirstAncestor("AppShell").Parent
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local FocusTargetFunction = require(Parent.AppShell.notificationGamepad).focusTarget
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactOtterModule = require(Parent.ReactOtter)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsModule = require(Parent.Signals)
local TraversalModule = require(Parent.AppFocus.traversal)
local SignalsReactModule = require(Parent.SignalsReact)
local UseTextModule = require(Parent.Localization.View.React.useText)
local ActionMapModule = require(Parent.Adaptivity.Input.actionMap)
local UseReducedMotionModule = require(Parent.Adaptivity.View.React.useReducedMotion)
local HeartbeatFunction = require(Parent.EngineSignals.engineMembers).heartbeat
local SwipeHandlerModule = require(script.Parent.swipeHandler)
local GuiService = game:GetService("GuiService")
local UseOverlayFunction = TypedFoundationHooksReactModule.useOverlay
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local UseTextSizeOffsetFunction = TypedFoundationHooksReactModule.useTextSizeOffset
local Start = require(script.Parent.notificationLayer).start
local config = {
	Growth = "Emphasis",
	Primary = "SoftEmphasis",
	Secondary = "Standard",
	Alert = "Alert"
}
local Shortcut = {}

for _, KeyCode in ActionMapModule.bindings("HoldToEnterOverlay", "Gamepad") do
	table.insert(Shortcut, { keyCode = KeyCode })
end
local Isolated = TraversalModule.isolated
local Selection = { Selectable = false }
local Layout = {
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 8)
}
local Layout1 = {
	FillDirection = Enum.FillDirection.Horizontal,
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 8)
}
local Layout2 = {
	FillDirection = Enum.FillDirection.Vertical,
	SortOrder = Enum.SortOrder.LayoutOrder
}
local MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), SignalsModule (copy), HeartbeatFunction (copy), UseTokensFunction (copy), FoundationModule (copy), Shortcut (copy)
	local Layout = p1.layout
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(0)
	TypedReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), Layout (copy), UseBindingResult2 (copy), HeartbeatFunction (upval)
		local Connection = nil
		
		local function _()
			-- upvalues: Connection (ref)
			if Connection ~= nil then
				Connection:Disconnect()
				Connection = nil
			end
		end
		
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: Layout (upval), Connection (ref), UseBindingResult2 (upval), HeartbeatFunction (upval)
			local NotificationHeldSinceResult = Layout.notificationHeldSince(p2)
			
			if Connection ~= nil then
				Connection:Disconnect()
				Connection = nil
			end
			UseBindingResult2(Layout.notificationHoldProgress() * 100)
			
			if NotificationHeldSinceResult ~= nil then
				Connection = HeartbeatFunction():Connect(function()
					-- upvalues: UseBindingResult2 (upval), Layout (upval)
					UseBindingResult2(Layout.notificationHoldProgress() * 100)
				end)
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), Connection (ref)
			Effect()
			
			if Connection ~= nil then
				Connection:Disconnect()
				Connection = nil
			end
		end
	end, { Layout })
	local Size800 = UseTokensFunction().Size.Size_800
	
	return TypedReactModule.createElement("CanvasGroup", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		GroupTransparency = if p1.isFocused then 0.5 else 0,
		LayoutOrder = 3,
		Size = UDim2.fromOffset(Size800, Size800),
		[TypedReactModule.Tag] = "data-testid=NotificationHold"
	}, {
		Ring = TypedReactModule.createElement(FoundationModule.Progress, {
			testId = "NotificationHoldProgress",
			shape = FoundationModule.Enums.ProgressShape.Circle,
			size = FoundationModule.Enums.ProgressSize.Medium,
			value = UseBindingResult
		}),
		Glyph = TypedReactModule.createElement(FoundationModule.Shortcut, {
			shortcut = Shortcut,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5)
		})
	})
end)

local function CountdownButton(p1)
	-- upvalues: SignalsReactModule (copy), UseTextModule (copy), TypedReactModule (copy), FoundationModule (copy), config (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.layout.notificationCountdowns)
	local FeatureNotificationsLabelSecondsAbbreviated = UseTextModule("Feature.Notifications.Label.SecondsAbbreviated")
	local Action = p1.action
	local UseSignalStateResultEntry = UseSignalStateResult[p1.index]
	
	return TypedReactModule.createElement(FoundationModule.Button, {
		text = if UseSignalStateResultEntry == nil then Action.text else `{Action.text} ({UseSignalStateResultEntry}{FeatureNotificationsLabelSecondsAbbreviated})`,
		variant = config[Action.variant or "Secondary"] or "Standard",
		onActivated = Action.onActivated,
		LayoutOrder = p1.index,
		Selectable = p1.isSelectable,
		ref = p1.buttonRef
	})
end

local function _(p1): Vector2
	return if p1 == "TopRight" then Vector2.new(1, 0) else Vector2.new(0.5, 0)
end

local _ = function(p1, p2): Vector2
	return if p2 then if p1 == "TopRight" then Vector2.new(1, 0) else Vector2.new(0.5, 0) elseif p1 == "TopRight" then Vector2.new(0, 0) else Vector2.new(0.5, 1)
end

local function openPosition(p1): UDim2
	-- upvalues: GuiService (copy)
	return if p1 == "TopRight" then UDim2.new(1, -5, 0, 68) else UDim2.new(0.5, 0, 0, 68 + GuiService:GetGuiInset().Y)
end

local function closedPosition(Placement, p1)
	-- upvalues: openPosition (copy), GuiService (copy)
	return if p1 then openPosition(Placement) elseif Placement == "TopRight" then UDim2.new(1, 20, 0, 68) else UDim2.new(0.5, 0, 0, -(GuiService:GetGuiInset().Y + 20))
end

local MemoResult1 = TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), UseReducedMotionModule (copy), UseTokensFunction (copy), UseTextSizeOffsetFunction (copy), TypedReactModule (copy), HeightFunction (copy), ReactOtterModule (copy), SwipeHandlerModule (copy), GuiService (copy), closedPosition (copy), FocusTargetFunction (copy), CountdownButton (copy), FoundationModule (copy), config (copy), Layout (copy), Selection (copy), Layout1 (copy), Layout2 (copy), MemoResult (copy), Isolated (copy)
	local Notification = p1.notification
	local Layout3 = p1.layout
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Layout3.notificationWidths)
	local UseSignalStateResult = SignalsReactModule.useSignalState(Layout3.notificationView)
	local Placement = UseSignalStateResult.placement
	local IsFocused = UseSignalStateResult.isFocused
	local MapResult = SignalsReactModule.useSignalBinding(Layout3.notificationView):map(function(p2)
		return p2.isFocused
	end)
	local UseReducedMotionModuleResult = UseReducedMotionModule()
	local UseTokensResult = UseTokensFunction()
	local Typography = UseTokensResult.Typography
	local UseTextSizeOffsetResult = UseTextSizeOffsetFunction()
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: HeightFunction (upval), Typography (copy), UseTextSizeOffsetResult (copy)
		return {
			MaxSize = Vector2.new(1e999, HeightFunction(Typography.TitleSmall, 2, UseTextSizeOffsetResult))
		}
	end, { Typography, UseTextSizeOffsetResult })
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: HeightFunction (upval), Typography (copy), UseTextSizeOffsetResult (copy)
		return {
			MaxSize = Vector2.new(1e999, HeightFunction(Typography.BodySmall, 2, UseTextSizeOffsetResult))
		}
	end, { Typography, UseTextSizeOffsetResult })
	local UseRefResult = TypedReactModule.useRef(p1.isOpen)
	UseRefResult.current = p1.isOpen
	local OnClosedFunction = p1.onClosed
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(1, function(p2)
		-- upvalues: UseRefResult (copy), OnClosedFunction (copy)
		if p2 == 1 and not UseRefResult.current then
			OnClosedFunction()
		end
	end)
	TypedReactModule.useEffect(function()
		-- upvalues: UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), p1 (copy)
		UseAnimatedBindingResult2(ReactOtterModule.spring(if p1.isOpen then 0 else 1, { frequency = 4, dampingRatio = 1 }))
	end, { p1.isOpen })
	local DismissNotificationFunction = Layout3.dismissNotification
	local SetNotificationPausedFunction = Layout3.setNotificationPaused
	local OnHoverFunction = Notification.onHover
	local UseResult = TypedReactModule.useCallback(function()
		-- upvalues: SetNotificationPausedFunction (copy), OnHoverFunction (copy)
		SetNotificationPausedFunction(true)
		
		if OnHoverFunction then
			OnHoverFunction()
		end
	end, { SetNotificationPausedFunction, OnHoverFunction })
	local UseResult1 = TypedReactModule.useCallback(function()
		-- upvalues: SetNotificationPausedFunction (copy)
		SetNotificationPausedFunction(false)
	end, { SetNotificationPausedFunction })
	local UseMemoResult2 = TypedReactModule.useMemo(function()
		-- upvalues: SwipeHandlerModule (upval), DismissNotificationFunction (copy)
		return SwipeHandlerModule({ Enum.SwipeDirection.Up, Enum.SwipeDirection.Right }, function()
			-- upvalues: DismissNotificationFunction (upval)
			DismissNotificationFunction("user")
		end)
	end, { DismissNotificationFunction })
	local UseResult2 = TypedReactModule.useCallback(function()
		-- upvalues: DismissNotificationFunction (copy)
		DismissNotificationFunction("user")
	end, { DismissNotificationFunction })
	local IsIsDismissable = Notification.isDismissable ~= false
	local IsIsDismissable1: boolean = UseSignalStateResult.isHovered and (UseSignalStateResult.isPointer and IsIsDismissable)
	local _UDim2: UDim2 = if Placement == "TopRight" then UDim2.new(1, -5, 0, 68) else UDim2.new(0.5, 0, 0, 68 + GuiService:GetGuiInset().Y)
	local ClosedPositionResult = closedPosition(Placement, UseReducedMotionModuleResult)
	local _Vector2: Vector2 = if Placement == "TopRight" then Vector2.new(1, 0) else Vector2.new(0.5, 0)
	local _Vector2_1: Vector2 = if UseReducedMotionModuleResult then if Placement == "TopRight" then Vector2.new(1, 0) else Vector2.new(0.5, 0) elseif Placement == "TopRight" then Vector2.new(0, 0) else Vector2.new(0.5, 1)
	local Actions = Notification.actions or {}
	local FocusTargetResult = FocusTargetFunction(Actions)
	local UseRefResult1 = TypedReactModule.useRef(nil)
	local UseRefResult2 = TypedReactModule.useRef(nil)
	local Elements = {}
	
	for i = 1, math.min(#Actions, 2) do
		local Action = Actions[i]
		
		if Action.countdownSec == nil then
			Elements[`Action{i}`] = TypedReactModule.createElement(FoundationModule.Button, {
				text = Action.text,
				variant = config[Action.variant or "Secondary"] or "Standard",
				onActivated = Action.onActivated,
				LayoutOrder = i,
				Selectable = MapResult,
				ref = if i == FocusTargetResult then UseRefResult2 else nil
			})
		else
			Elements[`Action{i}`] = TypedReactModule.createElement(CountdownButton, {
				layout = Layout3,
				action = Action,
				index = i,
				isSelectable = MapResult,
				buttonRef = if i == FocusTargetResult then UseRefResult2 else nil
			})
		end
	end
	local v1 = #Actions > 0
	local FocusFrames = Layout3.focusFrames
	TypedReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy), FocusFrames (copy)
		local Current = UseRefResult1.current
		local Current1 = UseRefResult2.current
		
		if Current == nil then
			return nil
		else
			local SetNotificationResult = FocusFrames.setNotification(Current)
			local SetNotificationTargetResult = if Current1 == nil then nil else FocusFrames.setNotificationTarget(Current1)
			
			return function()
				-- upvalues: SetNotificationTargetResult (copy), SetNotificationResult (copy)
				if SetNotificationTargetResult ~= nil then
					SetNotificationTargetResult()
				end
				SetNotificationResult()
			end
		end
	end, { FocusFrames, v1, FocusTargetResult })
	local HoldAvailable = v1 and (UseSignalStateResult.isDirectional and (UseSignalStateResult.holdAvailable or IsFocused))
	local Size800: number = UseTokensResult.Size.Size_800
	
	return TypedReactModule.createElement("Frame", {
		Active = true,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AnchorPoint = UseAnimatedBindingResult:map(function(Alpha)
			-- upvalues: _Vector2 (copy), _Vector2_1 (copy)
			return _Vector2:Lerp(_Vector2_1, Alpha)
		end),
		Position = TypedReactModule.joinBindings({
			step = UseAnimatedBindingResult,
			widths = UseSignalBindingResult
		}):map(function(p2): UDim2
			-- upvalues: _UDim2 (copy), ClosedPositionResult (copy), Placement (copy)
			local Widths = p2.widths
			
			return _UDim2:Lerp(ClosedPositionResult, p2.step) + UDim2.fromOffset(if Placement == "TopRight" then -Widths.marginRight else (Widths.marginLeft - Widths.marginRight) / 2, Widths.marginTop)
		end),
		Size = UseSignalBindingResult:map(function(p2): UDim2
			return if p2.viewportWidth < 500 then UDim2.new(0, p2.areaWidth - 24, 0, 0) else UDim2.new(0, 400, 0, 0)
		end),
		[TypedReactModule.Event.MouseEnter] = UseResult,
		[TypedReactModule.Event.MouseLeave] = UseResult1,
		[TypedReactModule.Event.TouchSwipe] = UseMemoResult2,
		[TypedReactModule.Tag] = "data-testid=NotificationCard"
	}, {
		Fade = TypedReactModule.createElement("CanvasGroup", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			GroupTransparency = UseAnimatedBindingResult,
			Size = UDim2.new(1, 0, 0, 0)
		}, {
			Body = TypedReactModule.createElement(FoundationModule.View, {
				tag = "bg-surface-100",
				cornerRadius = 8,
				padding = 12,
				testId = "NotificationBody",
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				layout = Layout,
				onActivated = Notification.onActivated,
				selection = Selection
			}, {
				Content = TypedReactModule.createElement(FoundationModule.View, {
					LayoutOrder = 1,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					layout = Layout1
				}, {
					Media = if Notification.media then TypedReactModule.createElement(FoundationModule.View, {
						LayoutOrder = 1,
						testId = "NotificationMedia",
						Size = UDim2.fromOffset(40, 40)
					}, {
						Image = TypedReactModule.createElement(FoundationModule.Image, { Image = Notification.media, Size = UDim2.fromScale(1, 1) })
					}) else nil,
					Texts = TypedReactModule.createElement(FoundationModule.View, {
						LayoutOrder = 2,
						Size = UDim2.new(1, (if Notification.media then -48 else 0) - (if HoldAvailable then Size800 + 8 else 0), 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						layout = Layout2
					}, {
						Title = if Notification.title then TypedReactModule.createElement(FoundationModule.Text, {
							tag = "size-full-0 auto-y text-title-small content-emphasis",
							TextWrapped = true,
							testId = "NotificationTitle",
							LayoutOrder = 1,
							Text = Notification.title,
							TextTruncate = Enum.TextTruncate.AtEnd,
							sizeConstraint = UseMemoResult,
							TextXAlignment = Enum.TextXAlignment.Left
						}) else nil,
						Text = TypedReactModule.createElement(FoundationModule.Text, {
							tag = "size-full-0 auto-y text-body-small content-default",
							TextWrapped = true,
							testId = "NotificationText",
							LayoutOrder = 2,
							Text = Notification.text,
							TextTruncate = Enum.TextTruncate.AtEnd,
							sizeConstraint = UseMemoResult1,
							TextXAlignment = Enum.TextXAlignment.Left
						})
					}),
					Hold = if HoldAvailable then TypedReactModule.createElement(MemoResult, { layout = Layout3, isFocused = IsFocused }) else nil
				}),
				Actions = if v1 then TypedReactModule.createElement(FoundationModule.View, {
					LayoutOrder = 2,
					ref = UseRefResult1,
					selectionGroup = Isolated,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					layout = Layout1
				}, Elements) else nil
			})
		}),
		Close = if IsIsDismissable1 then TypedReactModule.createElement(FoundationModule.View, {
			tag = "bg-surface-100 align-x-center align-y-center",
			cornerRadius = 4,
			ZIndex = 2,
			testId = "NotificationClose",
			Position = UDim2.fromOffset(-10, -10),
			Size = UDim2.fromOffset(22, 22),
			onActivated = UseResult2
		}, {
			Icon = TypedReactModule.createElement(FoundationModule.Icon, {
				name = FoundationModule.Enums.IconName.X,
				size = FoundationModule.Enums.IconSize.Small
			})
		}) else nil
	})
end)

local function NotificationPortal(p2)
	-- upvalues: UseOverlayFunction (copy), ReactRobloxModule (copy), TypedReactModule (copy), Start (copy), MemoResult1 (copy)
	local UseOverlayResult = UseOverlayFunction()
	
	return if UseOverlayResult == nil then nil else ReactRobloxModule.createPortal(TypedReactModule.createElement("Frame", {
		Active = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Selectable = false,
		Size = UDim2.fromScale(1, 1),
		ZIndex = Start,
		[TypedReactModule.Tag] = "data-testid=NotificationLayer"
	}, {
		Card = TypedReactModule.createElement(MemoResult1, {
			notification = p2.notification,
			layout = p2.layout,
			isOpen = p2.isOpen,
			onClosed = p2.onClosed
		})
	}), UseOverlayResult)
end

return TypedReactModule.memo(function(p2)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), NotificationPortal (copy)
	local Layout = p2.layout
	local UseSignalStateResult = SignalsReactModule.useSignalState(Layout.drawnNotification)
	local SequenceNumber = if UseSignalStateResult then UseSignalStateResult.notification.sequenceNumber else nil
	local NotificationClosedFunction = Layout.notificationClosed
	local UseResult = TypedReactModule.useCallback(function()
		-- upvalues: SequenceNumber (copy), NotificationClosedFunction (copy)
		if SequenceNumber ~= nil then
			NotificationClosedFunction(SequenceNumber)
		end
	end, { NotificationClosedFunction, SequenceNumber })
	
	if UseSignalStateResult == nil then
		return nil
	else
		local Notification = UseSignalStateResult.notification
		
		return TypedReactModule.createElement(NotificationPortal, {
			key = `Notification{Notification.sequenceNumber}`,
			notification = Notification,
			layout = Layout,
			isOpen = UseSignalStateResult.isOpen,
			onClosed = UseResult
		})
	end
end)