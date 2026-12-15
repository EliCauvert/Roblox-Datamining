local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local config = {
	[Enum.UserInputType.MouseMovement] = true,
	[Enum.UserInputType.Accelerometer] = true,
	[Enum.UserInputType.Gyro] = true,
	[Enum.UserInputType.Focus] = true,
	[Enum.UserInputType.None] = true
}

return function(p1)
	-- upvalues: UserInputService (copy), RunService (copy), config (copy)
	local IdleSeconds = if p1 == nil or p1.idleSeconds == nil then 1 else p1.idleSeconds
	local LongFrameSeconds = if p1 == nil or p1.longFrameSeconds == nil then 0.05 else p1.longFrameSeconds
	local Clock = if p1 == nil or p1.clock == nil then os.clock else p1.clock
	local ClockResult = Clock()
	local ClockResult1 = Clock()
	
	local function onInput(Input)
		-- upvalues: config (upval), ClockResult (ref), Clock (copy)
		if not config[Input.UserInputType] then
			ClockResult = Clock()
		end
	end
	
	local Connections = {
		(if p1 == nil or p1.inputBegan == nil then UserInputService.InputBegan else p1.inputBegan):Connect(onInput),
		(if p1 == nil or p1.inputChanged == nil then UserInputService.InputChanged else p1.inputChanged):Connect(onInput),
		(if p1 == nil or p1.heartbeat == nil then RunService.Heartbeat else p1.heartbeat):Connect(function(p2)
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
			
			return LongFrameSeconds >= ClockResult2 - ClockResult1 and IdleSeconds <= ClockResult2 - ClockResult
		end,
		destroy = function()
			-- upvalues: Connections (copy)
			for _, connection in Connections do
				connection:Disconnect()
			end
		end
	}
end