local config = {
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
	-- upvalues: config (copy)
	return if p1 == nil then nil else config[p1]
end