-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local HttpService = game:GetService("HttpService")
local SduiApiStorePostConfigContentType = { Json = "Json", Proto = "Proto" }
local Map = {
	[SduiApiStorePostConfigContentType.Json] = "application/json",
	[SduiApiStorePostConfigContentType.Proto] = "application/x-protobuf"
}

return {
	SduiApiStorePostConfigContentType = SduiApiStorePostConfigContentType,
	getBodyFromPostConfig = function(p1)
		-- upvalues: SduiApiStorePostConfigContentType (copy), HttpService (copy)
		if p1.body then
			if p1.contentType == SduiApiStorePostConfigContentType.Json then
				return HttpService:JSONEncode(p1.body)
			elseif p1.contentType == SduiApiStorePostConfigContentType.Proto then
				return buffer.tostring(p1.protoMessage.encode(p1.body))
			end
		end
		return nil
	end,
	getContentTypeHeaderFromPostConfig = function(p1)
		-- upvalues: Map (copy)
		return if p1.contentType then Map[p1.contentType] else nil
	end
}