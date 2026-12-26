-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Players = game:GetService("Players")

return function(p1)
	-- upvalues: Players (copy)
	local LocalPlayer = (p1 or Players).LocalPlayer
	
	return if LocalPlayer and LocalPlayer.UserId > 0 then LocalPlayer.UserId else nil
end