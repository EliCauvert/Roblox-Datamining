-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local AppBloxModule = require(Parent.AppBlox)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SnackbarWrapper = AppBloxModule.SnackbarWrapper
local View = FoundationModule.View
local UseOverlayFunction = FoundationModule.Hooks.useOverlay
local UseTokensFunction = FoundationModule.Hooks.useTokens

return ReactModule.memo(function(p1)
	-- upvalues: UseOverlayFunction (copy), UseTokensFunction (copy), ReactModule (copy), ReactRobloxModule (copy), View (copy), SnackbarWrapper (copy)
	local UseOverlayResult = UseOverlayFunction()
	local UseTokensResult = UseTokensFunction()
	local OnCloseFunction = p1.onClose
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: OnCloseFunction (copy)
		OnCloseFunction()
	end, { OnCloseFunction, p1.shownAt })
	
	if UseOverlayResult == nil then
		return nil
	else
		return ReactRobloxModule.createPortal(ReactModule.createElement(View, { tag = "size-full", ZIndex = 999 }, {
			Snackbar = ReactModule.createElement(SnackbarWrapper, {
				autoDismissDelaySeconds = 3,
				hideCloseAffordance = true,
				titleText = p1.titleText,
				closeSnackbar = UseResult,
				Position = UDim2.new(0.5, 0, 1, -UseTokensResult.Padding.Large),
				AnchorPoint = Vector2.new(0.5, 1),
				dismissSwipeDirection = Enum.SwipeDirection.Down
			})
		}), UseOverlayResult)
	end
end)