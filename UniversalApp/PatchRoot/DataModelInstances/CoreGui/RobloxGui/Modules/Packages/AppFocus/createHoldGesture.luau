local Parent = script:FindFirstAncestor("AppFocus").Parent
local ActionMapModule = require(Parent.Adaptivity.Input.actionMap)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local CreateFocusManagerModule = require(script.Parent.createFocusManager)
local GetButtonHoldStoreFunction = require(script.Parent.createButtonHoldStore).getButtonHoldStore
local StartHoldTimerModule = require(script.Parent.startHoldTimer)

return function(p1)
	-- upvalues: RuntimeHostModule (copy), ActionMapModule (copy), CreateFocusManagerModule (copy), GetButtonHoldStoreFunction (copy), StartHoldTimerModule (copy)
	local Clock = RuntimeHostModule.getRuntimeHost().clock
	local Target = p1.target
	local Action = p1.action
	local HoldOfResult = if Action == nil then nil else ActionMapModule.holdOf(Action)
	local Flag = false
	local DelayResult = nil
	local Flag1 = false
	local v1 = nil
	local List4 = nil
	local Flag2 = false
	
	local function _(p2)
		-- upvalues: p1 (copy)
		local EnabledFunction = p1.enabled
		
		return EnabledFunction == nil or EnabledFunction(p2)
	end
	
	local _ = function()
		-- upvalues: DelayResult (ref)
		local Callback: () -> () = DelayResult
		DelayResult = nil
		
		if Callback then
			Callback()
		end
	end
	
	local _ = function()
		-- upvalues: p1 (copy), DelayResult (ref), Flag (ref)
		if p1.shouldSuppress == nil or p1.shouldSuppress() then
			local Callback: () -> () = DelayResult
			DelayResult = nil
			
			if Callback then
				Callback()
			end
			Flag = true
		end
	end
	
	local function onHoldChanged(p2, p3)
		-- upvalues: DelayResult (ref), p1 (copy), Flag (ref), Clock (copy)
		if p3 ~= nil then
			local Callback: () -> () = DelayResult
			DelayResult = nil
			
			if Callback then
				Callback()
			end
			if p1.onHoldStart then
				p1.onHoldStart(p2)
				
				return
			end
		elseif Flag and DelayResult == nil then
			DelayResult = Clock.delay(0, function()
				-- upvalues: DelayResult (upval), Flag (upval)
				DelayResult = nil
				Flag = false
			end)
		end
	end
	
	local function onIntent()
		-- upvalues: p1 (copy), DelayResult (ref), Flag (ref)
		if p1.suppressPressFrom == "intent" and (p1.shouldSuppress == nil or p1.shouldSuppress()) then
			local Callback: () -> () = DelayResult
			DelayResult = nil
			
			if Callback then
				Callback()
			end
			Flag = true
		end
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy), DelayResult (ref), Flag (ref)
		if p1.shouldSuppress == nil or p1.shouldSuppress() then
			local Callback: () -> () = DelayResult
			DelayResult = nil
			
			if Callback then
				Callback()
			end
			Flag = true
		end
		p1.onHold(p2)
	end
	
	local _ = function()
		-- upvalues: v1 (ref)
		local v2 = v1
		
		if v2 == nil then return end
		for i = #v2, 1, -1 do
			v2[i]()
		end
		v1 = nil
	end
	
	local _ = function(p2)
		-- upvalues: List4 (ref)
		local List = List4
		
		if List == nil then
			List4 = { p2 }
			
			return
		else
			table.insert(List, p2)
		end
	end
	
	local function armKeys()
		-- upvalues: Action (copy), HoldOfResult (copy), v1 (ref), p1 (copy), CreateFocusManagerModule (upval), Target (copy), GetButtonHoldStoreFunction (upval), onHoldChanged (copy), onIntent (copy), DelayResult (ref), Flag (ref)
		if Action ~= nil and HoldOfResult ~= nil and v1 == nil then
			local HoldSec = HoldOfResult.holdSec
			local EventName = p1.eventName or Action
			local HoldOnTargetResults = {}
			v1 = HoldOnTargetResults
			table.insert(HoldOnTargetResults, CreateFocusManagerModule.getFocusManager().holdOnTarget({
				target = Target,
				action = Action,
				eventName = p1.eventName,
				keyCodes = p1.keyCodes,
				enabled = function(_)
					-- upvalues: p1 (upval)
					local EnabledFunction = p1.enabled
					
					return EnabledFunction == nil or EnabledFunction("Key")
				end,
				onHoldChanged = function(p2)
					-- upvalues: GetButtonHoldStoreFunction (upval), EventName (copy), HoldSec (copy), onHoldChanged (upval)
					if p2 == nil then
						GetButtonHoldStoreFunction().stop(EventName)
					else
						GetButtonHoldStoreFunction().start(EventName, HoldSec)
					end
					onHoldChanged("Key", p2)
				end,
				onIntent = onIntent,
				onComplete = function()
					-- upvalues: p1 (upval), DelayResult (upval), Flag (upval)
					if p1.shouldSuppress == nil or p1.shouldSuppress() then
						local Callback: () -> () = DelayResult
						DelayResult = nil
						
						if Callback then
							Callback()
						end
						Flag = true
					end
					p1.onHold("Key")
				end
			}))
			
			return
		end
	end
	
	if p1.hasTouch then
		local IsNotEndMatch = false
		local TouchLongPressConnection = Target.TouchLongPress:Connect(function(_, UserInputState)
			-- upvalues: IsNotEndMatch (ref), Flag1 (ref), p1 (copy)
			if UserInputState == Enum.UserInputState.Begin then
				if not Flag1 then
					local EnabledFunction = p1.enabled
					
					if EnabledFunction == nil or EnabledFunction("Touch") then
						Flag1 = true
						IsNotEndMatch = true
						p1.onHold("Touch")
						
						return
					end
				end
				return
			elseif IsNotEndMatch then
				Flag1 = true
				IsNotEndMatch = UserInputState ~= Enum.UserInputState.End
			end
		end)
		local List = List4
		
		if List == nil then
			List4 = { TouchLongPressConnection }
		else
			table.insert(List, TouchLongPressConnection)
		end
		local Connection = Target:GetPropertyChangedSignal("GuiState"):Connect(function()
			-- upvalues: Flag1 (ref)
			Flag1 = false
		end)
		local List1 = List4
		
		if List1 == nil then
			List4 = { Connection }
		else
			table.insert(List1, Connection)
		end
	end
	local StartHoldTimerModuleResult = if p1.hasMouse and HoldOfResult ~= nil then StartHoldTimerModule(Clock, {
		shouldEndOnComplete = false,
		intentSec = HoldOfResult.intentSec,
		holdSec = HoldOfResult.holdSec,
		onHoldChanged = function(p2)
			-- upvalues: onHoldChanged (copy)
			onHoldChanged("Mouse", p2)
		end,
		onIntent = onIntent,
		onComplete = function()
			-- upvalues: p1 (copy), DelayResult (ref), Flag (ref)
			if p1.shouldSuppress == nil or p1.shouldSuppress() then
				local Callback: () -> () = DelayResult
				DelayResult = nil
				
				if Callback then
					Callback()
				end
				Flag = true
			end
			p1.onHold("Mouse")
		end
	}) else nil
	
	if StartHoldTimerModuleResult then
		local InputBeganConnection = Target.InputBegan:Connect(function(Input)
			-- upvalues: p1 (copy), StartHoldTimerModuleResult (copy)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 then
				local EnabledFunction = p1.enabled
				
				if EnabledFunction == nil or EnabledFunction("Mouse") then
					StartHoldTimerModuleResult.press()
				end
			end
		end)
		local List2 = List4
		
		if List2 == nil then
			List4 = { InputBeganConnection }
		else
			table.insert(List2, InputBeganConnection)
		end
		local InputEndedConnection = Target.InputEnded:Connect(function(Input)
			-- upvalues: StartHoldTimerModuleResult (copy)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 then
				StartHoldTimerModuleResult.release()
			end
		end)
		local List3 = List4
		
		if List3 == nil then
			List4 = { InputEndedConnection }
		else
			table.insert(List3, InputEndedConnection)
		end
	end
	return {
		setSelected = function(p2)
			-- upvalues: Flag2 (ref), armKeys (copy), v1 (ref)
			if Flag2 then return end
			if p2 then
				armKeys()
				
				return
			end
			local v3 = v1
			
			if v3 == nil then return end
			for i = #v3, 1, -1 do
				v3[i]()
			end
			v1 = nil
		end,
		consumePress = function()
			-- upvalues: Flag1 (ref), Flag (ref)
			if Flag1 then
				Flag1 = false
				
				return true
			else
				return Flag
			end
		end,
		stop = function()
			-- upvalues: Flag2 (ref), v1 (ref), StartHoldTimerModuleResult (copy), List4 (ref)
			if Flag2 then return end
			Flag2 = true
			local v4 = v1
			
			if v4 ~= nil then
				for i = #v4, 1, -1 do
					v4[i]()
				end
				v1 = nil
			end
			if StartHoldTimerModuleResult then
				StartHoldTimerModuleResult.release()
			end
			local Connections = List4
			List4 = nil
			
			if Connections then
				for _, connection in Connections do
					connection:Disconnect()
				end
			end
		end
	}
end