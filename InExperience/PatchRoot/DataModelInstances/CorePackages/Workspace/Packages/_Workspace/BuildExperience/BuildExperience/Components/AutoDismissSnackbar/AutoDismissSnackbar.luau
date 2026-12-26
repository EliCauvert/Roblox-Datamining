-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local ResponsiveModule = require(Parent.Responsive)
local SnackbarDeprecated = FoundationModule.Snackbar_DEPRECATED

return function(p1)
	-- upvalues: FoundationModule (copy), ResponsiveModule (copy), ReactModule (copy), ReactRobloxModule (copy), SnackbarDeprecated (copy)
	local UseOverlayResult = FoundationModule.Hooks.useOverlay()
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local IsUsePreferredInputResultMatch = ResponsiveModule.usePreferredInput() == ResponsiveModule.Input.Directional
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy)
		local DelayedThread = task.delay(p1.autoDismissSeconds, p1.onClose)
		
		return function()
			-- upvalues: DelayedThread (copy)
			task.cancel(DelayedThread)
		end
	end, { p1.autoDismissSeconds, p1.onClose })
	
	if UseOverlayResult == nil then
		return nil
	else
		return ReactRobloxModule.createPortal(ReactModule.createElement(SnackbarDeprecated, {
			ZIndex = 999,
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -UseTokensResult.Padding.XLarge),
			title = p1.title,
			action = p1.action,
			onClose = if IsUsePreferredInputResultMatch then nil else p1.onClose,
			testId = p1.testId
		}), UseOverlayResult)
	end
end