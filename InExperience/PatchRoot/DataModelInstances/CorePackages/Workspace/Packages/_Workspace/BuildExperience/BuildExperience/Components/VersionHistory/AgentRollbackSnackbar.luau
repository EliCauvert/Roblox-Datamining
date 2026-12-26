-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local BuildAgentRollbackSnackbarAutoDismissSeconds = game:DefineFastInt("BuildAgentRollbackSnackbarAutoDismissSeconds", 4)

return function(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), BuildAgentRollbackSnackbarAutoDismissSeconds (copy), ReactRobloxModule (copy)
	local UseOverlayResult = FoundationModule.Hooks.useOverlay()
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	ReactModule.useEffect(function()
		-- upvalues: BuildAgentRollbackSnackbarAutoDismissSeconds (upval), p1 (copy)
		local DelayedThread = task.delay(BuildAgentRollbackSnackbarAutoDismissSeconds, p1.onClose)
		
		return function()
			-- upvalues: DelayedThread (copy)
			task.cancel(DelayedThread)
		end
	end, { p1.onClose })
	
	if UseOverlayResult == nil then
		return nil
	else
		return ReactRobloxModule.createPortal(ReactModule.createElement(FoundationModule.Snackbar_DEPRECATED, {
			testId = "build-agent-rollback-snackbar",
			ZIndex = 999,
			AnchorPoint = Vector2.new(0.5, 1),
			onClose = p1.onClose,
			Position = UDim2.new(0.5, 0, 1, -UseTokensResult.Padding.XLarge),
			title = p1.title
		}), UseOverlayResult)
	end
end