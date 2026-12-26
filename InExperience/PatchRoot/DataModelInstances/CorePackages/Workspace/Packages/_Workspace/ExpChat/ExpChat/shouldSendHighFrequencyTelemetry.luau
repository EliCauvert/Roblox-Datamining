-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local LocalPlayer = game:GetService("Players").LocalPlayer

return function(p1): boolean
	-- upvalues: LocalPlayer (copy)
	return LocalPlayer and LocalPlayer.UserId % 10000 < p1 or false
end