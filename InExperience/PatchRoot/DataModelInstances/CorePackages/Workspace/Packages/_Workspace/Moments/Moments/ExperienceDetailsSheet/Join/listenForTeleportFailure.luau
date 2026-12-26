-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")

return function(Callback)
	-- upvalues: Players (copy), TeleportService (copy)
	local LocalPlayer = Players.LocalPlayer
	local Connection = nil
	
	local function disconnect() --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Connection (ref)
		if Connection ~= nil then
			Connection:Disconnect()
			Connection = nil
		end
	end
	
	Connection = TeleportService.TeleportInitFailed:Connect(function(Player)
		-- upvalues: LocalPlayer (copy), Connection (ref), Callback (copy), disconnect (copy)
		if Player == LocalPlayer then
			disconnect()
			Callback()
		end
	end)
	
	return disconnect
end