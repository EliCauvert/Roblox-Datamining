-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.chatTypes)

return {
	create = function(Text)
		-- upvalues: HttpService (copy)
		return {
			type = "resource",
			resource = {
				mimeType = "text/plain",
				uri = "pasted-text:" .. HttpService:GenerateGUID(false),
				text = Text
			}
		}
	end,
	getPastedText = function(p1)
		return if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "pasted-text:" then p1.resource.text else nil
	end,
	getId = function(p1)
		return if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "pasted-text:" then string.sub(p1.resource.uri, 13) else nil
	end,
	hasPastedText = function(List): boolean
		for _, Value in List do
			if (if Value.type == "resource" and string.sub(Value.resource.uri, 1, 12) == "pasted-text:" then Value.resource.text else nil) ~= nil then
				return true
			end
		end
		return false
	end
}