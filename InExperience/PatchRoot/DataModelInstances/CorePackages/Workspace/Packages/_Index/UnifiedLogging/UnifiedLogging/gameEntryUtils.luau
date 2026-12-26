-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	extractFieldsFromGameEntry = function(p1)
		return if p1 then { universeId = p1.universeId, placeId = p1.placeId } else {}
	end
}