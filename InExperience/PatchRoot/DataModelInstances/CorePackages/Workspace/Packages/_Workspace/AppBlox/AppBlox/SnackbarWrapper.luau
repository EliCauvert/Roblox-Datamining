-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script:FindFirstAncestor("AppBlox").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local RoactUtilsModule = require(Parent.RoactUtils)
local UseDeviceInsetsFunction = require(Parent.Responsive).useDeviceInsets
local ShouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local FFlagFixOverlayTopInsetForDeviceSafeInsets = require(Parent.SharedFlags).FFlagFixOverlayTopInsetForDeviceSafeInsets
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local SnackbarDeprecated = FoundationModule.Snackbar_DEPRECATED
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector

return ReactModule.memo(function(Frame)
	-- upvalues: ReactModule (copy), FFlagTrustedFriendStarEnabled (copy), UseSelectorFunction (copy), FFlagFixOverlayTopInsetForDeviceSafeInsets (copy), UseDeviceInsetsFunction (copy), ShouldUseDeviceSafeInsets (copy), UseScaledValueFunction (copy), SnackbarDeprecated (copy)
	ReactModule.useEffect(function()
		-- upvalues: Frame (copy)
		local DelayedThread = if Frame.autoDismissDelaySeconds then task.delay(Frame.autoDismissDelaySeconds, Frame.closeSnackbar) else nil
		
		return function()
			-- upvalues: DelayedThread (ref)
			if DelayedThread then
				task.cancel(DelayedThread)
				DelayedThread = nil
			end
		end
	end, { Frame.closeSnackbar, Frame.autoDismissDelaySeconds })
	local DismissSwipeDirection = if FFlagTrustedFriendStarEnabled then Frame.dismissSwipeDirection else nil
	local UseResult = ReactModule.useCallback(function(_, p1)
		-- upvalues: DismissSwipeDirection (copy), Frame (copy)
		if p1 == (DismissSwipeDirection or Enum.SwipeDirection.Up) then
			Frame.closeSnackbar()
		end
	end, { Frame.closeSnackbar, DismissSwipeDirection })
	local Data = if Frame.buttonText and Frame.onButtonActivated then {
		text = Frame.buttonText,
		onActivated = Frame.onButtonActivated
	} else nil
	local UseSelectorResult = UseSelectorFunction(function(p1)
		return p1.GlobalGuiInset or { left = 0, top = 0, right = 0, bottom = 0 }
	end)
	local UseSelectorResult1 = UseSelectorFunction(function(p1)
		return p1.TopBar.statusBarHeight
	end)
	local Top = 0
	
	if FFlagFixOverlayTopInsetForDeviceSafeInsets then
		local UseDeviceInsetsResult = UseDeviceInsetsFunction()
		Top = if ShouldUseDeviceSafeInsets then UseDeviceInsetsResult.top else 0
	end
	local UseScaledValueResult = UseScaledValueFunction(20)
	
	return ReactModule.createElement("Frame", {
		AnchorPoint = Frame.AnchorPoint or Vector2.new(0.5, 0),
		Position = Frame.Position or UDim2.new(0.5, 0, 0, UseScaledValueResult + UseSelectorResult.top + UseSelectorResult1 + Top),
		AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1,
		Selectable = false,
		Active = true,
		[ReactModule.Event.TouchSwipe] = UseResult
	}, {
		ReactModule.createElement(SnackbarDeprecated, {
			title = Frame.titleText,
			icon = Frame.icon,
			action = Data,
			onClose = if Frame.hideCloseAffordance then nil else Frame.closeSnackbar
		})
	})
end)