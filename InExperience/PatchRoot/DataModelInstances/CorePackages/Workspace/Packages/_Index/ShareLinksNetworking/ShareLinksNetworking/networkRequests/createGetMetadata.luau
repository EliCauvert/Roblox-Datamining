-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent
local ApiUrlModule = require(Parent.API_URL)
local _ = require(Parent.networkingShareLinkTypes)

return function(p1)
	-- upvalues: ApiUrlModule (copy)
	local GetMetadata = p1.roduxNetworking.POST("get-metadata", function(Callback, p2)
		-- upvalues: ApiUrlModule (upval)
		return Callback(ApiUrlModule):path("sharelinks"):path("v1"):path("get-metadata"):body({ linkType = p2.linkType, linkId = p2.linkId })
	end)
	
	if p1.useMockedResponse then
		GetMetadata.Mock.clear()
		GetMetadata.Mock.reply(function()
			return {
				responseBody = { data = "{ \"universeId\": 123, \"placeId\": 456 }" }
			}
		end)
	end
	return GetMetadata
end