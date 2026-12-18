local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(script.Parent.chatTypes)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)
local PickedTextFileAttachment = if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatCore.pickedTextFileAttachment else nil
local IsUnknownMimeTypeModule = require(BuildExperience.FilePicker.isUnknownMimeType)
local _ = require(BuildExperience.FilePicker.readTextFileAsync)
local config = {
	NotText = "NotSupported",
	Empty = "NotSupported",
	TooLarge = "TooLarge"
}

local function _(p1): string
	-- upvalues: HttpService (copy)
	return `picked-file:{HttpService:GenerateGUID(false)}/{p1}`
end

local function create(p1, Text, MimeType)
	-- upvalues: HttpService (copy)
	return {
		type = "resource",
		resource = {
			uri = `picked-file:{HttpService:GenerateGUID(false)}/{p1}`,
			text = Text,
			mimeType = MimeType
		}
	}
end

local function createLoading(p1)
	-- upvalues: HttpService (copy)
	return {
		type = "resource",
		loadStatus = "Loading",
		resource = {
			text = "",
			uri = `picked-file:{HttpService:GenerateGUID(false)}/{p1}`
		}
	}
end

local function getFileName(p1)
	return if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "picked-file:" then string.match(p1.resource.uri, "^[^/]*/(.+)$") else nil
end

return {
	create = if FFlagBuildExperienceUseBuildUIModule then PickedTextFileAttachment.create else create,
	createLoading = if FFlagBuildExperienceUseBuildUIModule then PickedTextFileAttachment.createLoading else createLoading,
	settle = function(p1, p2, p3)
		-- upvalues: config (copy), IsUnknownMimeTypeModule (copy)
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
			loadError = config[p2.status] or "LoadFailed"
		}
	end,
	getFileName = if FFlagBuildExperienceUseBuildUIModule then PickedTextFileAttachment.getFileName else getFileName,
	getId = function(p1)
		return if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "picked-file:" then string.match(p1.resource.uri, "^[^/]*", 13) else nil
	end
}