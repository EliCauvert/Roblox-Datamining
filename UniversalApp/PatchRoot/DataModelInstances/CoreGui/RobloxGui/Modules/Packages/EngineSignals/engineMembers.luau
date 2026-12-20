local FocusNavigationModule = require(script:FindFirstAncestor("EngineSignals").Parent.FocusNavigation)

return {
	heartbeat = function()
		return game:GetService("RunService").Heartbeat
	end,
	preRender = function()
		return game:GetService("RunService").PreRender
	end,
	touchStarted = function()
		return game:GetService("UserInputService").TouchStarted
	end,
	touchEnded = function()
		return game:GetService("UserInputService").TouchEnded
	end,
	showLeaveConfirmation = function()
		return game:GetService("GuiService").ShowLeaveConfirmation
	end,
	broadcastBackNotConsumed = function()
		game:GetService("GuiService"):BroadcastNotification("", 7)
	end,
	isEngineFeatureEnabled = function(Name)
		return game:GetEngineFeature(Name)
	end,
	bindCoreAction = function(ActionName, FunctionToBind, p1)
		game:GetService("ContextActionService"):BindCoreActionAtPriority(ActionName, FunctionToBind, false, Enum.ContextActionPriority.High.Value, table.unpack(p1))
	end,
	unbindCoreAction = function(ActionName)
		game:GetService("ContextActionService"):UnbindCoreAction(ActionName)
	end,
	coreGui = function()
		-- upvalues: FocusNavigationModule (copy)
		return FocusNavigationModule.EngineInterface.CoreGui
	end,
	playerGui = function()
		-- upvalues: FocusNavigationModule (copy)
		return FocusNavigationModule.EngineInterface.PlayerGui
	end
}