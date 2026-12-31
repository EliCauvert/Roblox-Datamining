local ContextActionService = game:GetService("ContextActionService")
local AdjustStickModule = require(script.Parent.adjustStick)
local Value = Enum.ContextActionPriority.High.Value
local list = { Enum.KeyCode.DPadLeft, Enum.KeyCode.DPadRight }
local list1 = {
	Enum.KeyCode.DPadLeft,
	Enum.KeyCode.DPadRight,
	Enum.KeyCode.DPadUp,
	Enum.KeyCode.DPadDown
}
local config = {
	[Enum.KeyCode.DPadLeft] = Vector2.new(-1, 0),
	[Enum.KeyCode.DPadRight] = Vector2.new(1, 0),
	[Enum.KeyCode.DPadUp] = Vector2.new(0, -1),
	[Enum.KeyCode.DPadDown] = Vector2.new(0, 1)
}
local config1 = {
	bindAction = function(ActionName, FunctionToBind, PriorityLevel, p1)
		-- upvalues: ContextActionService (copy)
		ContextActionService:BindCoreActionAtPriority(ActionName, FunctionToBind, false, PriorityLevel, table.unpack(p1))
	end,
	unbindAction = function(ActionName)
		-- upvalues: ContextActionService (copy)
		ContextActionService:UnbindCoreAction(ActionName)
	end,
	heartbeat = game:GetService("RunService").Heartbeat
}
local Count = 0

return function(p1, Callback, p2, p3)
	-- upvalues: config1 (copy), Count (ref), config (copy), Value (copy), list (copy), list1 (copy), AdjustStickModule (copy)
	local P7 = p3 or config1
	Count += 1
	local Text = "AvatarWorkshopAdjust" .. Count .. "Step"
	local Text1 = "AvatarWorkshopAdjust" .. Count .. "Stick"
	local Axes = p1.axes
	local Step = p1.step
	local Speed = p1.speed
	local Flag = false
	
	if Step and p2.onStep then
		local OnStepFunction = p2.onStep
		Flag = true
		P7.bindAction(Text, function(_, UserInputState, Input)
			-- upvalues: Callback (copy), config (upval), OnStepFunction (copy), Step (copy)
			if not Callback() then
				return Enum.ContextActionResult.Pass
			end
			if UserInputState == Enum.UserInputState.Begin then
				local Entry = config[Input.KeyCode]
				
				if Entry then
					OnStepFunction(Entry * Step)
				end
			end
			return Enum.ContextActionResult.Sink
		end, Value, if Axes == 1 then list else list1)
	end
	local Connection = nil
	local Flag1 = false
	
	local function _()
		-- upvalues: Flag1 (ref), p2 (copy)
		if Flag1 then
			Flag1 = false
			
			if p2.onScrubEnded then
				p2.onScrubEnded()
			end
		end
	end
	
	if Speed and p2.onScrub then
		local OnScrubFunction = p2.onScrub
		local ZeroVector = Vector2.zero
		local ZeroVector1 = Vector2.zero
		local v1 = false
		local Inverted = false
		
		local _ = function()
			-- upvalues: Callback (copy), v1 (ref), Inverted (ref), AdjustStickModule (upval), ZeroVector1 (ref), ZeroVector (ref)
			local CallbackResult = Callback()
			
			if CallbackResult and not v1 then
				Inverted = not AdjustStickModule.isDeflected(ZeroVector1)
			end
			if not CallbackResult then
				Inverted = false
				ZeroVector = Vector2.zero
			end
			v1 = CallbackResult
			
			return CallbackResult
		end
		
		P7.bindAction(Text1, function(_, UserInputState, p4)
			-- upvalues: ZeroVector1 (ref), Callback (copy), v1 (ref), Inverted (ref), AdjustStickModule (upval), ZeroVector (ref), Axes (copy)
			ZeroVector1 = if UserInputState == Enum.UserInputState.End or UserInputState == Enum.UserInputState.Cancel then Vector2.zero else Vector2.new(p4.Position.X, p4.Position.Y)
			local CallbackResult = Callback()
			
			if CallbackResult and not v1 then
				Inverted = not AdjustStickModule.isDeflected(ZeroVector1)
			end
			if not CallbackResult then
				Inverted = false
				ZeroVector = Vector2.zero
			end
			v1 = CallbackResult
			
			if not CallbackResult then
				return Enum.ContextActionResult.Pass
			end
			if not Inverted then
				if AdjustStickModule.isDeflected(ZeroVector1) then
					return Enum.ContextActionResult.Pass
				end
				Inverted = true
			end
			if AdjustStickModule.isOffAxis(ZeroVector1, Axes) and AdjustStickModule.isDeflected(ZeroVector1) then
				ZeroVector = Vector2.zero
				
				return Enum.ContextActionResult.Pass
			else
				ZeroVector = ZeroVector1
				
				return Enum.ContextActionResult.Sink
			end
		end, Value, { Enum.KeyCode.Thumbstick1 })
		Connection = P7.heartbeat:Connect(function(p4)
			-- upvalues: Callback (copy), v1 (ref), Inverted (ref), AdjustStickModule (upval), ZeroVector1 (ref), ZeroVector (ref), Axes (copy), Speed (copy), Flag1 (ref), OnScrubFunction (copy), p2 (copy)
			local CallbackResult = Callback()
			
			if CallbackResult and not v1 then
				Inverted = not AdjustStickModule.isDeflected(ZeroVector1)
			end
			if not CallbackResult then
				Inverted = false
				ZeroVector = Vector2.zero
			end
			v1 = CallbackResult
			local Delta = AdjustStickModule.getDelta(ZeroVector, Axes, Speed, p4)
			
			if Delta then
				Flag1 = true
				OnScrubFunction(Delta)
				
				return
			end
			if Flag1 then
				Flag1 = false
				
				if p2.onScrubEnded then
					p2.onScrubEnded()
				end
			end
		end)
	end
	return function()
		-- upvalues: Flag (ref), P7 (copy), Text (copy), Connection (ref), p1 (copy), Flag1 (ref), p2 (copy), Text1 (copy)
		if Flag then
			P7.unbindAction(Text)
		end
		if Connection then
			Connection:Disconnect()
			
			if p1.endOnUnbind and Flag1 then
				Flag1 = false
				
				if p2.onScrubEnded then
					p2.onScrubEnded()
				end
			end
			Flag1 = false
			P7.unbindAction(Text1)
		end
	end
end