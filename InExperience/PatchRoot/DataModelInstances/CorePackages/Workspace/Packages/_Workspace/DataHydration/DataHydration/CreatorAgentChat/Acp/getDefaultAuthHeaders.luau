-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Players = game:GetService("Players")

return function()
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer == nil then
		return {}
	else
		local Text = tostring(LocalPlayer.UserId)
		
		return {
			["X-Roblox-User-Id"] = Text,
			["Robloxctx-authenticated-userid"] = Text
		}
	end
end