-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(script.Parent.chatTypes)
local IsUnknownMimeTypeModule = require(BuildExperience.FilePicker.isUnknownMimeType)
local _ = require(BuildExperience.FilePicker.readTextFileAsync)
local Config = {
	NotText = "NotSupported",
	Empty = "NotSupported",
	TooLarge = "TooLarge"
}

local function createUri(p1): string --[[ Line: 27 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	return `picked-file:{HttpService:GenerateGUID(false)}/{p1}`
end

return {
	create = function(p1, Text, MimeType)
		-- upvalues: HttpService (copy), createUri (copy)
		return {
			type = "resource",
			resource = { uri = createUri(p1), text = Text, mimeType = MimeType }
		}
	end,
	createLoading = function(p1)
		-- upvalues: HttpService (copy), createUri (copy)
		return {
			type = "resource",
			loadStatus = "Loading",
			resource = { text = "", uri = createUri(p1) }
		}
	end,
	settle = function(p1, p2, p3)
		-- upvalues: Config (copy), IsUnknownMimeTypeModule (copy)
		return if p2.status == "Success" then {
			type = "resource",
			resource = {
				uri = p1.resource.uri,
				text = p2.text,
				mimeType = if IsUnknownMimeTypeModule(p3) then "text/plain" else p3
			}
		} else {
			type = "resource",
			loadStatus = "Error",
			resource = p1.resource,
			loadError = Config[p2.status] or "LoadFailed"
		}
	end,
	getFileName = function(p1): string?
		if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "picked-file:" then
			return string.match(p1.resource.uri, "^[^/]*/(.+)$")
		else
			return nil
		end
	end,
	getId = function(p1): string?
		if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "picked-file:" then
			return string.match(p1.resource.uri, "^[^/]*", 13)
		else
			return nil
		end
	end
}