-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ThumbnailsUrl = require(script.Parent.Parent.Parent.Http).Url.THUMBNAILS_URL

return function(p1)
	-- upvalues: ThumbnailsUrl (copy)
	return p1.roduxNetworking.POST("GetThumbnailByAssetId", function(Callback, p2)
		-- upvalues: ThumbnailsUrl (upval)
		return Callback(ThumbnailsUrl):path("v1"):path("batch"):body({
			{
				targetId = p2.assetId,
				type = p2.assetType,
				size = p2.size
			}
		})
	end)
end