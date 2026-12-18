local HttpService = game:GetService("HttpService")
local _ = require(script.Parent.chatTypes)

local function create(Text)
	-- upvalues: HttpService (copy)
	return {
		type = "resource",
		resource = {
			mimeType = "text/plain",
			uri = "pasted-text:" .. HttpService:GenerateGUID(false),
			text = Text
		}
	}
end

local function getPastedText(p1)
	return if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "pasted-text:" then p1.resource.text else nil
end

local function getId(p1)
	return if p1.type == "resource" and string.sub(p1.resource.uri, 1, 12) == "pasted-text:" then string.sub(p1.resource.uri, 13) else nil
end

local function hasPastedText(List): boolean
	for _, value in List do
		if (if value.type == "resource" and string.sub(value.resource.uri, 1, 12) == "pasted-text:" then value.resource.text else nil) ~= nil then
			return true
		end
	end
	return false
end

if require(script.Parent.Parent.Flags.FFlagBuildExperienceUseBuildUI) then
	local PastedTextAttachment = require(script.Parent.Parent.Parent.BuildUI).ChatCore.pastedTextAttachment
	
	return {
		create = PastedTextAttachment.create,
		getPastedText = PastedTextAttachment.getPastedText,
		getId = getId,
		hasPastedText = PastedTextAttachment.hasPastedText
	}
else
	return {
		create = create,
		getPastedText = getPastedText,
		getId = getId,
		hasPastedText = hasPastedText
	}
end