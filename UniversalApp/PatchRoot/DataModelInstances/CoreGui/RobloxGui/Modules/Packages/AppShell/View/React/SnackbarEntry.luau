local Parent = script:FindFirstAncestor("AppShell").Parent
local FoundationModule = require(Parent.Foundation)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactOtterModule = require(Parent.ReactOtter)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsReactModule = require(Parent.SignalsReact)
local SwipeHandlerModule = require(script.Parent.swipeHandler)
local UserInputService = game:GetService("UserInputService")
local UseOverlayFunction = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact).useOverlay
local Snackbar = require(script.Parent.notificationLayer).snackbar

local function _(p1, p2)
	-- upvalues: Parent (copy), SignalsReactModule (copy)
	local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	SignalsReactModule.useSignalState(LocalizationStore.getLocaleId)
	
	return if p2 or p1 == "" then p1 else LocalizationStore.getText(p1)(false)
end

local function useStatusBarHeight()
	-- upvalues: TypedReactModule (copy), UserInputService (copy)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(UserInputService.StatusBarSize.Y)
	TypedReactModule.useEffect(function()
		-- upvalues: UserInputService (upval), UseBindingResult2 (copy)
		local Connection = UserInputService:GetPropertyChangedSignal("StatusBarSize"):Connect(function()
			-- upvalues: UseBindingResult2 (upval), UserInputService (upval)
			UseBindingResult2(UserInputService.StatusBarSize.Y)
		end)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	end, {})
	
	return UseBindingResult
end

local MemoResult = TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), ReactOtterModule (copy), SwipeHandlerModule (copy), useStatusBarHeight (copy), SignalsReactModule (copy), Parent (copy), FoundationModule (copy)
	local Snackbar = p1.snackbar
	local Clock = p1.clock
	local RemoveSnackbarFunction = p1.removeSnackbar
	local UseRefResult = TypedReactModule.useRef(nil)
	local UseRefResult1 = TypedReactModule.useRef(false)
	local UseRefResult2 = TypedReactModule.useRef(nil)
	local Action = Snackbar.action
	local DismissAfterSec = Snackbar.dismissAfterSec or 3
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(1, (TypedReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), RemoveSnackbarFunction (copy), UseRefResult (copy), Clock (copy), DismissAfterSec (copy), UseRefResult2 (copy)
		if UseRefResult1.current then
			RemoveSnackbarFunction()
			
			return
		end
		if UseRefResult.current == nil then
			UseRefResult.current = Clock.delay(DismissAfterSec, function()
				-- upvalues: UseRefResult (upval), UseRefResult2 (upval)
				UseRefResult.current = nil
				UseRefResult2.current(false)
			end)
		end
	end, { Clock, RemoveSnackbarFunction, DismissAfterSec })))
	local config = {
		dampingRatio = 1,
		frequency = if Snackbar.shouldSlideIn then 4 else 150
	}
	
	function UseRefResult2.current(p2)
		-- upvalues: UseRefResult1 (copy), Snackbar (copy), UseRefResult (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), config (copy)
		if UseRefResult1.current then return end
		UseRefResult1.current = true
		
		if not p2 and Snackbar.onDismissed ~= nil then
			task.spawn(Snackbar.onDismissed)
		end
		if UseRefResult.current ~= nil then
			UseRefResult.current()
			UseRefResult.current = nil
		end
		UseAnimatedBindingResult2(ReactOtterModule.spring(1, config))
	end
	
	TypedReactModule.useEffect(function()
		-- upvalues: UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), config (copy), UseRefResult (copy)
		UseAnimatedBindingResult2(ReactOtterModule.spring(0, config))
		
		return function()
			-- upvalues: UseRefResult (upval)
			if UseRefResult.current ~= nil then
				UseRefResult.current()
				UseRefResult.current = nil
			end
		end
	end, {})
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: SwipeHandlerModule (upval), UseRefResult2 (copy)
		return SwipeHandlerModule({ Enum.SwipeDirection.Up }, function()
			-- upvalues: UseRefResult2 (upval)
			UseRefResult2.current(false)
		end)
	end, {})
	local UseRefResult3 = TypedReactModule.useRef(nil)
	TypedReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), UseMemoResult (copy)
		local Current = UseRefResult3.current
		
		if Current == nil then
			return function() end
		else
			Current.Active = true
			local TouchSwipeConnection = Current.TouchSwipe:Connect(function(SwipeDirection, NumberOfTouches)
				-- upvalues: UseMemoResult (upval), Current (copy)
				UseMemoResult(Current, SwipeDirection, NumberOfTouches)
			end)
			
			return function()
				-- upvalues: TouchSwipeConnection (copy)
				TouchSwipeConnection:Disconnect()
			end
		end
	end, { UseMemoResult })
	local UseResult = TypedReactModule.useCallback(function()
		-- upvalues: UseRefResult2 (copy)
		UseRefResult2.current(false)
	end, {})
	local UseStatusBarHeightResult = useStatusBarHeight()
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(TypedReactModule.useCallback(function(p2)
		-- upvalues: p1 (copy)
		return p1.layout.safeArea(p2).coreUiTop
	end, { p1.layout }))
	local UseMemoResult1 = TypedReactModule.useMemo(function()
		-- upvalues: TypedReactModule (upval), UseSignalBindingResult (copy), UseStatusBarHeightResult (copy)
		return TypedReactModule.joinBindings({
			coreUiTop = UseSignalBindingResult,
			statusBarHeight = UseStatusBarHeightResult
		})
	end, { UseSignalBindingResult, UseStatusBarHeightResult })
	local Title = Snackbar.title
	local IsIsLocalized = Snackbar.isLocalized == true
	local LocalizationStore = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	SignalsReactModule.useSignalState(LocalizationStore.getLocaleId)
	local Title1 = if IsIsLocalized or Title == "" then Title else LocalizationStore.getText(Title)(false)
	local Label = if Action then Action.label else ""
	local IsIsLocalized1 = Snackbar.isLocalized == true
	local LocalizationStore1 = require(Parent.Localization.createLocalizationStore).getLocalizationStore()
	SignalsReactModule.useSignalState(LocalizationStore1.getLocaleId)
	local Label1 = if IsIsLocalized1 or Label == "" then Label else LocalizationStore1.getText(Label)(false)
	local UseResult1 = TypedReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), UseRefResult2 (copy), Action (copy)
		if UseRefResult1.current then return end
		UseRefResult2.current(true)
		
		if Action ~= nil then
			task.spawn(Action.onActivated)
		end
	end, { Action })
	
	return TypedReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Position = UseAnimatedBindingResult:map(function(p2): UDim2
			return UDim2.fromScale(0, -p2)
		end),
		Active = false,
		[TypedReactModule.Tag] = "data-testid=SnackbarSlider"
	}, {
		Snackbar = TypedReactModule.createElement(FoundationModule.Snackbar_DEPRECATED, {
			ref = UseRefResult3,
			title = Title1,
			icon = Snackbar.icon,
			action = if Action then { text = Label1, onActivated = UseResult1 } else nil,
			onClose = if Snackbar.shouldShowCloseAffordance == true then UseResult else nil,
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UseMemoResult1:map(function(p2): UDim2
				return UDim2.new(0.5, 0, 0, p2.coreUiTop + p2.statusBarHeight + 20)
			end)
		})
	})
end)

local function NotificationPortal(p1)
	-- upvalues: UseOverlayFunction (copy), ReactRobloxModule (copy), TypedReactModule (copy), Snackbar (copy), MemoResult (copy), GetRuntimeHostFunction (copy)
	local UseOverlayResult = UseOverlayFunction()
	
	return if UseOverlayResult == nil then nil else ReactRobloxModule.createPortal(TypedReactModule.createElement("Frame", {
		Active = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Selectable = false,
		Size = UDim2.fromScale(1, 1),
		ZIndex = Snackbar,
		[TypedReactModule.Tag] = "data-testid=SnackbarLayer"
	}, {
		Entry = TypedReactModule.createElement(MemoResult, {
			layout = p1.layout,
			snackbar = p1.snackbar,
			clock = GetRuntimeHostFunction().clock,
			removeSnackbar = p1.removeSnackbar
		})
	}), UseOverlayResult)
end

return TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), TypedReactModule (copy), NotificationPortal (copy)
	local Layout = p1.layout
	local UseSignalStateResult = SignalsReactModule.useSignalState(Layout.snackbar)
	
	return if UseSignalStateResult == nil then nil else TypedReactModule.createElement(NotificationPortal, {
		key = `Snackbar{UseSignalStateResult.sequenceNumber}`,
		layout = Layout,
		snackbar = UseSignalStateResult,
		removeSnackbar = Layout.removeSnackbar
	})
end)