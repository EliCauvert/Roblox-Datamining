-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Set = {
	[Enum.UserInputType.MouseMovement] = true,
	[Enum.UserInputType.Accelerometer] = true,
	[Enum.UserInputType.Gyro] = true,
	[Enum.UserInputType.Focus] = true,
	[Enum.UserInputType.None] = true
}

return function(p1)
	-- upvalues: UserInputService (copy), RunService (copy), Set (copy)
	local IdleSeconds = if p1 == nil or p1.idleSeconds == nil then 1 else p1.idleSeconds
	local LongFrameSeconds = if p1 == nil or p1.longFrameSeconds == nil then 0.05 else p1.longFrameSeconds
	local InputBegan = if p1 == nil or p1.inputBegan == nil then UserInputService.InputBegan else p1.inputBegan
	local InputChanged = if p1 == nil or p1.inputChanged == nil then UserInputService.InputChanged else p1.inputChanged
	local Heartbeat = if p1 == nil or p1.heartbeat == nil then RunService.Heartbeat else p1.heartbeat
	local Clock = if p1 == nil or p1.clock == nil then os.clock else p1.clock
	local ClockResult = Clock()
	local ClockResult1 = Clock()
	
	local function onInput(Input)
		-- upvalues: Set (upval), ClockResult (ref), Clock (copy)
		if not Set[Input.UserInputType] then
			ClockResult = Clock()
		end
	end
	
	local Connections = {
		InputBegan:Connect(onInput),
		InputChanged:Connect(onInput),
		Heartbeat:Connect(function(p2)
			-- upvalues: ClockResult1 (ref), Clock (copy), LongFrameSeconds (copy), ClockResult (ref)
			ClockResult1 = Clock()
			
			if LongFrameSeconds < p2 then
				ClockResult = ClockResult1
			end
		end)
	}
	
	return {
		isIdle = function(): boolean
			-- upvalues: Clock (copy), ClockResult1 (ref), LongFrameSeconds (copy), ClockResult (ref), IdleSeconds (copy)
			local ClockResult2 = Clock()
			
			return not (LongFrameSeconds < ClockResult2 - ClockResult1) and IdleSeconds <= ClockResult2 - ClockResult
		end,
		destroy = function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	}
end