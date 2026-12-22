local RunService = game:GetService("RunService")
local t = {}

return function(Callback, p1, p2)
	-- upvalues: t (copy), RunService (copy)
	local P0 = p1 or 8000
	local P1 = p2 or 14
	
	return function(p3)
		-- upvalues: t (upval), RunService (upval), Callback (copy), P0 (copy), P1 (copy)
		for i in t do
			i.abandoned = true
		end
		while next(t) ~= nil do
			task.wait()
		end
		local config = { abandoned = false }
		t[config] = true
		local Count = 0
		local Count1 = 0
		local HeartbeatConnection = RunService.Heartbeat:Connect(function()
			-- upvalues: Count (ref)
			Count += 1
		end)
		local Flag = false
		local Message = ""
		local Success, Result = pcall(function()
			-- upvalues: Callback (upval), config (copy), Count1 (ref), p3 (copy), Count (ref), P0 (upval), P1 (upval), Flag (ref), Message (ref)
			Callback(function()
				-- upvalues: config (upval), Count1 (upval), p3 (upval), Count (upval), P0 (upval), P1 (upval), Flag (upval), Message (upval)
				if config.abandoned then return end
				Count1 += 1
				local Success, Result = pcall(p3)
				
				if Success then return end
				if P0 > Count or P1 > Count1 then
					error(Result, 0)
					
					return
				end
				Flag = true
				
				if type(Result) == "table" and type(Result.message) == "string" then
					Message = Result.message
					
					return
				else
					Message = tostring(Result)
				end
			end, { timeout = 60000 }):expect()
		end)
		HeartbeatConnection:Disconnect()
		t[config] = nil
		
		if config.abandoned then
			error("settle abandoned: the test that started it has finished", 0)
		end
		if not Success then
			error(Result, 0)
		end
		if Flag then
			error(`settle timed out after {P0} frames and {P1} checks: {Message}`, 0)
		end
	end
end