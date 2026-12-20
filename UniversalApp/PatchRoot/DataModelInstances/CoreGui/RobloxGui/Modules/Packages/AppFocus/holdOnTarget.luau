local Parent = script:FindFirstAncestor("AppFocus").Parent
local ActionMapModule = require(Parent.Adaptivity.Input.actionMap)
local CreateLoggerModule = require(Parent.Host.createLogger)
local StartHoldTimerModule = require(script.Parent.startHoldTimer)
local AppFocus = CreateLoggerModule("AppFocus")

local function noop() end

local v1 = (function()
	-- upvalues: ActionMapModule (copy)
	local EventMapResults = {}
	
	for i, action in ActionMapModule.actions do
		if action.hold ~= nil then
			EventMapResults[i] = ActionMapModule.eventMap({ i })
		end
	end
	return table.freeze(EventMapResults)
end)()

return function(p1, p2, p3, Callback)
	-- upvalues: ActionMapModule (copy), AppFocus (copy), noop (copy), StartHoldTimerModule (copy), v1 (copy)
	local Target = p3.target
	local Action = p3.action
	local EventName = p3.eventName or Action
	local HoldOfResult = ActionMapModule.holdOf(Action)
	
	if HoldOfResult == nil then
		AppFocus.error("an action that is not a hold was given to holdOnTarget", { action = Action })
		
		return noop
	end
	local Config = nil
	local StartHoldTimerModuleResult = StartHoldTimerModule(p2, {
		shouldEndOnComplete = false,
		intentSec = HoldOfResult.intentSec,
		holdSec = HoldOfResult.holdSec,
		onHoldChanged = p3.onHoldChanged,
		onIntent = p3.onIntent,
		onComplete = function()
			-- upvalues: p3 (copy), Config (ref), Callback (copy)
			p3.onComplete()
			
			if Config ~= nil then
				Callback(Config)
			end
		end
	})
	local KeyCodes = p3.keyCodes
	local v2 = nil
	
	if KeyCodes == nil and EventName == Action then
		v2 = v1[Action]
	else
		local EventNames = {}
		
		if KeyCodes == nil then
			for i in v1[Action] do
				EventNames[i] = EventName
			end
		else
			for _, keyCode in KeyCodes do
				EventNames[keyCode] = EventName
			end
		end
		v2 = EventNames
	end
	local function v18(p4)
		-- upvalues: Config (ref), p3 (copy), StartHoldTimerModuleResult (copy), Callback (copy), p2 (copy)
		local EventData = p4.eventData
		Config = {
			eventName = p4.eventName,
			keyCode = if EventData == nil then nil else EventData.KeyCode,
			userInputType = if EventData == nil then nil else EventData.UserInputType
		}
		local UserInputState = if EventData == nil then nil else EventData.UserInputState
		
		if UserInputState == Enum.UserInputState.Begin then
			if p3.enabled(false) then
				if EventData == nil or EventData.immediateDispatch ~= true then
					StartHoldTimerModuleResult.press()
					
					return
				end
				if StartHoldTimerModuleResult.isHolding() then
					StartHoldTimerModuleResult.cancelPending()
					p3.onComplete()
					
					if Config ~= nil then
						Callback(Config)
						
						return
					end
				else
					p3.onHoldChanged(p2.now())
					p3.onComplete()
					
					if Config ~= nil then
						Callback(Config)
					end
					p3.onHoldChanged(nil)
					
					return
				end
			end
		elseif UserInputState == Enum.UserInputState.End or UserInputState == Enum.UserInputState.Cancel then
			StartHoldTimerModuleResult.release()
		end
	end
	
	p1:registerEventMap(Target, v2)
	p1:registerEventHandler(Target, EventName, v18)
	local Flag = false
	
	return function()
		-- upvalues: Flag (ref), p1 (copy), Target (copy), EventName (copy), v18 (copy), v2 (ref), StartHoldTimerModuleResult (copy)
		if not Flag then
			Flag = true
			p1:deregisterEventHandler(Target, EventName, v18)
			p1:deregisterEventMap(Target, v2)
			StartHoldTimerModuleResult.release()
			
			return
		end
	end
end