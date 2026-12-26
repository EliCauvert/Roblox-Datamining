-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Map = {
	[10] = "Feature.Avatar.Message.LookApiInvalidOwnership",
	[14] = "Feature.Avatar.Message.LookApiInvalidOutfit",
	[15] = "Feature.Avatar.Message.LookApiAvatarHashModerated",
	[33] = "Feature.Avatar.Message.LookApiUnownedEmote",
	[34] = "Feature.Avatar.Message.LookApiUnownedBackground",
	[35] = "Feature.Avatar.Message.LookApiPlusIneligibleBackground",
	[36] = "Feature.Avatar.Message.LookApiItemNotPubliclyVisible",
	[37] = "Feature.Avatar.Message.LookApiInvalidEmoteOrBackground"
}

return function(p1)
	-- upvalues: Map (copy)
	return if p1 == nil then nil else Map[p1]
end