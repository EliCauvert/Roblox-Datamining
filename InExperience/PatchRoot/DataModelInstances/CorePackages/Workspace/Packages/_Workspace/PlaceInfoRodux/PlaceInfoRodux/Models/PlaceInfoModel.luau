-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	new = function()
		return {}
	end,
	fromWeb = function(p1)
		local p2 = p1 or {}
		p2.placeId = tostring(p2.placeId)
		
		return p2
	end
}