-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Players = game:GetService("Players")

return function(p1)
	-- upvalues: Players (copy)
	local p2 = p1 or Players.LocalPlayer
	
	return if p2 == nil or p2.UserId <= 0 then nil else "newGame:" .. tostring(p2.UserId)
end