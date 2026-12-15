local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local SendBuildExperienceEventModule = require(script.Parent.sendBuildExperienceEvent)
local _ = require(BuildExperience.FilePicker.startPickedImageUpload)

local function _(p1, Key, p2: number)
	if p2 ~= nil then
		p1[Key] = tostring((math.round(p2 * 1000)))
	end
end

return function(p1, Outcome, p2)
	-- upvalues: SendBuildExperienceEventModule (copy)
	local config = { outcome = Outcome }
	local LoadSeconds: number = p2.loadSeconds
	
	if LoadSeconds ~= nil then
		config.loadMs = tostring((math.round(LoadSeconds * 1000)))
	end
	local UploadSeconds: number = p2.uploadSeconds
	
	if UploadSeconds ~= nil then
		config.uploadMs = tostring((math.round(UploadSeconds * 1000)))
	end
	local ModerationSeconds: number = p2.moderationSeconds
	
	if ModerationSeconds ~= nil then
		config.moderationMs = tostring((math.round(ModerationSeconds * 1000)))
	end
	SendBuildExperienceEventModule("CHAT_PHOTO_UPLOAD_FINISHED", p1, config)
end