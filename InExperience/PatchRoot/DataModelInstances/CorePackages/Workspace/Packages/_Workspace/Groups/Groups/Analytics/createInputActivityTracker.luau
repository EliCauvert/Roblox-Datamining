-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Set = {
	[Enum.UserInputType.Keyboard] = true,
	[Enum.UserInputType.MouseButton1] = true,
	[Enum.UserInputType.MouseButton2] = true,
	[Enum.UserInputType.MouseButton3] = true,
	[Enum.UserInputType.Touch] = true
}
local Set1 = {
	[Enum.UserInputType.MouseWheel] = true,
	[Enum.UserInputType.Touch] = true
}

local function defaultInputSource() --[[ Line: 49 | Recovered 1 call inlined by the compiler ]]
	return (game:GetService("UserInputService"))
end

return function(p1)
	-- upvalues: Set (copy), Set1 (copy), defaultInputSource (copy)
	local ClockFunction = p1.clock
	local InputSource = p1.inputSource or defaultInputSource()
	local ClockResult = ClockFunction()
	local Connections = {
		InputSource.InputBegan:Connect(function(Input)
			-- upvalues: Set (upval), ClockResult (ref), ClockFunction (copy)
			if Set[Input.UserInputType] then
				ClockResult = ClockFunction()
			end
		end),
		InputSource.InputChanged:Connect(function(Input)
			-- upvalues: Set1 (upval), ClockResult (ref), ClockFunction (copy)
			if Set1[Input.UserInputType] then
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
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	}
end