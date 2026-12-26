-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1, PlaceId)
	assert(type(PlaceId) == "string", "Expected placeId to be a string")
	p1:setRBXEventStream("PlacesList", "openModalFromGameTile", { placeId = PlaceId })
end