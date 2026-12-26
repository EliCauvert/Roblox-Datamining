-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Players = game:GetService("Players")
local StudioService = if game:GetService("RunService"):IsStudio() then game:GetService("StudioService") else nil

return function(p1)
	-- upvalues: Players (copy), StudioService (copy)
	local p2 = p1 or Players
	
	if p2.LocalPlayer then
		return p2.LocalPlayer.UserId
	elseif StudioService then
		return StudioService:GetUserId()
	else
		return 0
	end
end