-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Methods = {
	getPlaceId = function()
		return game.PlaceId
	end,
	teleport = function(PlaceId)
		game:GetService("TeleportService"):Teleport(PlaceId)
	end
}

return function(p1)
	-- upvalues: Methods (copy)
	local p2 = p1 or Methods
	local PlaceId = p2.getPlaceId()
	
	if PlaceId == 0 then
		warn("AccountUpgrade: cannot rejoin, PlaceId is 0")
		
		return false
	end
	local Success, Result = pcall(function()
		-- upvalues: p2 (copy), PlaceId (copy)
		p2.teleport(PlaceId)
	end)
	
	if not Success then
		warn(`AccountUpgrade: rejoin failed, {tostring(Result)}`)
	end
	return Success
end