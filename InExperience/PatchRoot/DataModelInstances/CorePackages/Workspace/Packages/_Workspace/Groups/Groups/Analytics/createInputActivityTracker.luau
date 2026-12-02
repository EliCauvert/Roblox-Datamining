local config = {
	[Enum.UserInputType.Keyboard] = true,
	[Enum.UserInputType.MouseButton1] = true,
	[Enum.UserInputType.MouseButton2] = true,
	[Enum.UserInputType.MouseButton3] = true,
	[Enum.UserInputType.Touch] = true
}
local config1 = {
	[Enum.UserInputType.MouseWheel] = true,
	[Enum.UserInputType.Touch] = true
}

local function _()
	return (game:GetService("UserInputService"))
end

return function(p1)
	-- upvalues: config (copy), config1 (copy)
	local ClockFunction = p1.clock
	local InputSource = p1.inputSource or game:GetService("UserInputService")
	local ClockResult = ClockFunction()
	local Connections = {
		InputSource.InputBegan:Connect(function(Input)
			-- upvalues: config (upval), ClockResult (ref), ClockFunction (copy)
			if config[Input.UserInputType] then
				ClockResult = ClockFunction()
			end
		end),
		InputSource.InputChanged:Connect(function(Input)
			-- upvalues: config1 (upval), ClockResult (ref), ClockFunction (copy)
			if config1[Input.UserInputType] then
				ClockResult = ClockFunction()
			end
		end)
	}
	
	return {
		reset = function()
			-- upvalues: ClockResult (ref), ClockFunction (copy)
			ClockResult = ClockFunction()
		end,
		getTimeSinceLastAction = function(): number
			-- upvalues: ClockFunction (copy), ClockResult (ref)
			return (math.max(0, ClockFunction() - ClockResult))
		end,
		dispose = function()
			-- upvalues: Connections (copy)
			for _, connection in Connections do
				connection:Disconnect()
			end
		end
	}
end