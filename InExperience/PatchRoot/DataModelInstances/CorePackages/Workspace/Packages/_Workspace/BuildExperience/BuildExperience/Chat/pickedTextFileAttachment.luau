local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.chatTypes)

return {
	create = function(p1, Text, MimeType)
		-- upvalues: HttpService (copy)
		return {
			type = "resource",
			resource = {
				uri = `picked-file:{HttpService:GenerateGUID(false)}/{p1}`,
				text = Text,
				mimeType = MimeType
			}
		}
	end,
	getFileName = function(p1)
		return if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "picked-file:" then string.match(p1.resource.uri, "^[^/]*/(.+)$") else nil
	end
}