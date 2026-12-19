local Parent = script:FindFirstAncestor("AppFocus").Parent
local ActionMapModule = require(Parent.Adaptivity.Input.actionMap)
local CreateLoggerModule = require(Parent.Host.createLogger)
local SignalsModule = require(Parent.Signals)
local StartHoldTimerModule = require(script.Parent.startHoldTimer)
local AppFocus = CreateLoggerModule("AppFocus")

local function noop() end

return function(p1, p2, p3, p4)
	-- upvalues: ActionMapModule (copy), AppFocus (copy), noop (copy), StartHoldTimerModule (copy), SignalsModule (copy)
	local HoldOfResult = ActionMapModule.holdOf(p4.action)
	
	if HoldOfResult == nil then
		AppFocus.error("an action that is not a hold was given to holdKey", { action = p4.action })
		
		return noop
	else
		local BindingsResult = ActionMapModule.bindings(p4.action)
		local StartHoldTimerModuleResult = StartHoldTimerModule(p2, {
			shouldEndOnComplete = true,
			holdSec = HoldOfResult.holdSec,
			onHoldChanged = p4.onHoldChanged,
			onComplete = p4.onComplete
		})
		local InputBeganConnection = p1.InputBegan:Connect(function(Input, GameProcessed)
			-- upvalues: BindingsResult (copy), StartHoldTimerModuleResult (copy), p3 (copy), p4 (copy)
			if table.find(BindingsResult, Input.KeyCode) ~= nil and not GameProcessed and not StartHoldTimerModuleResult.isHolding() and not p3.getTextBoxFocused(false) and p4.enabled(false) then
				StartHoldTimerModuleResult.press()
				
				return
			end
		end)
		local InputEndedConnection = p1.InputEnded:Connect(function(Input)
			-- upvalues: BindingsResult (copy), StartHoldTimerModuleResult (copy)
			if table.find(BindingsResult, Input.KeyCode) ~= nil then
				StartHoldTimerModuleResult.release()
			end
		end)
		local Effect = SignalsModule.createEffect(function(p5)
			-- upvalues: p4 (copy), StartHoldTimerModuleResult (copy)
			if not p4.enabled(p5) then
				StartHoldTimerModuleResult.release()
			end
		end)
		
		return function()
			-- upvalues: Effect (copy), InputBeganConnection (copy), InputEndedConnection (copy), StartHoldTimerModuleResult (copy)
			Effect()
			InputBeganConnection:Disconnect()
			InputEndedConnection:Disconnect()
			StartHoldTimerModuleResult.release()
		end
	end
end