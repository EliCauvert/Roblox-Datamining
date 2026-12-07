local RunService = game:GetService("RunService")
local ReactModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.React)
local v1 = nil
local v2 = nil
local Count = 0
local HeartbeatConnection = nil

local function _()
	-- upvalues: v1 (ref), v2 (ref), ReactModule (copy)
	if v1 == nil or v2 == nil then
		v1, v3 = ReactModule.createBinding(os.clock())
	end
	return v1, v2
end

local function subscribe()
	-- upvalues: Count (ref), HeartbeatConnection (ref), v1 (ref), v2 (ref), ReactModule (copy), RunService (copy)
	Count += 1
	
	if HeartbeatConnection == nil then
		if v1 == nil or v2 == nil then
			v1, v3 = ReactModule.createBinding(os.clock())
		end
		local Callback = v2
		HeartbeatConnection = RunService.Heartbeat:Connect(function()
			-- upvalues: Callback (copy)
			Callback(os.clock())
		end)
	end
	local Flag = true
	
	return function()
		-- upvalues: Flag (ref), Count (upval), HeartbeatConnection (upval)
		if not Flag then return end
		Flag = false
		Count -= 1
		
		if Count == 0 and HeartbeatConnection then
			HeartbeatConnection:Disconnect()
			HeartbeatConnection = nil
		end
	end
end

return {
	useTypingDotsClock = function()
		-- upvalues: ReactModule (copy), subscribe (copy), v1 (ref), v2 (ref)
		ReactModule.useEffect(subscribe, {})
		
		if v1 == nil or v2 == nil then
			v1, v3 = ReactModule.createBinding(os.clock())
		end
		return v1
	end,
	isRunning = function(): boolean
		-- upvalues: HeartbeatConnection (ref)
		return HeartbeatConnection ~= nil
	end
}