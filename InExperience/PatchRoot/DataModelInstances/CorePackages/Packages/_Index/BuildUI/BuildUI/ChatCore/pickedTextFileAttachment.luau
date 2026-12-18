local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.chatTypes)

local function _(p1): string
	-- upvalues: HttpService (copy)
	return `picked-file:{HttpService:GenerateGUID(false)}/{p1}`
end

return {
	create = function(p1, Text, p2)
		-- upvalues: HttpService (copy)
		return {
			type = "resource",
			resource = {
				uri = `picked-file:{HttpService:GenerateGUID(false)}/{p1}`,
				text = Text,
				mimeType = if p2 == nil or p2 == "" then "text/plain" else p2
			}
		}
	end,
	createLoading = function(p1)
		-- upvalues: HttpService (copy)
		return {
			type = "resource",
			loadStatus = "Loading",
			resource = {
				text = "",
				uri = `picked-file:{HttpService:GenerateGUID(false)}/{p1}`
			}
		}
	end,
	settleSuccess = function(p1, Text, p2)
		return {
			type = "resource",
			resource = {
				uri = p1.resource.uri,
				text = Text,
				mimeType = if p2 == nil or p2 == "" then "text/plain" else p2
			}
		}
	end,
	settleError = function(p1, LoadError)
		return {
			type = "resource",
			loadStatus = "Error",
			resource = p1.resource,
			loadError = LoadError
		}
	end,
	getFileName = function(p1)
		return if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "picked-file:" then string.match(p1.resource.uri, "^[^/]*/(.+)$") else nil
	end
}