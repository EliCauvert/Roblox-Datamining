-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RunService = game:GetService("RunService")

return function(p1, Callback, p2)
	-- upvalues: RunService (copy)
	local Connection = nil
	Connection = (p2 or RunService.Heartbeat):Connect(function()
		-- upvalues: p1 (copy), Connection (ref), Callback (copy)
		if not p1.Parent then
			Connection:Disconnect()
			
			return
		end
		if p1.IsLoaded then
			Connection:Disconnect()
			Callback()
		end
	end)
	
	return Connection
end