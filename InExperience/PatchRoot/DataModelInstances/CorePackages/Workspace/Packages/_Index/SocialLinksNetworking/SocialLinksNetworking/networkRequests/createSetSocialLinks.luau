-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ApiUrlModule = require(script.Parent.Parent.API_URL)

return function(p1)
	-- upvalues: ApiUrlModule (copy)
	return p1.roduxNetworking.POST("SetSocialLinks", function(Callback, p2)
		-- upvalues: ApiUrlModule (upval)
		return Callback(ApiUrlModule):path("v1"):path("promotion-channels"):body({
			promotionChannelsVisibilityPrivacy = p2.promotionChannelsVisibilityPrivacy,
			facebook = p2.facebook,
			twitter = p2.twitter,
			youtube = p2.youtube,
			twitch = p2.twitch,
			guilded = p2.guilded
		})
	end)
end