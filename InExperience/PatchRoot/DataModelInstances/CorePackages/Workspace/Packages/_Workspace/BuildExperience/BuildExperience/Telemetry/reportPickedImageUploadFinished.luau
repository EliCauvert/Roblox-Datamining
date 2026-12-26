-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Chat.chatTypes)
local SendBuildExperienceEventModule = require(script.Parent.sendBuildExperienceEvent)
local _ = require(BuildExperience.FilePicker.startPickedImageUpload)

local function setMilliseconds(p1, Key, LoadSeconds: number) --[[ Line: 12 | Recovered 3 calls inlined by the compiler ]]
	if LoadSeconds ~= nil then
		p1[Key] = tostring((math.round(LoadSeconds * 1000)))
	end
end

return function(p1, Outcome, p2)
	-- upvalues: SendBuildExperienceEventModule (copy), setMilliseconds (copy)
	local Data = { outcome = Outcome }
	local LoadSeconds: number = p2.loadSeconds
	setMilliseconds(Data, "loadMs", LoadSeconds)
	local UploadSeconds: number = p2.uploadSeconds
	setMilliseconds(Data, "uploadMs", UploadSeconds)
	local ModerationSeconds: number = p2.moderationSeconds
	setMilliseconds(Data, "moderationMs", ModerationSeconds)
	SendBuildExperienceEventModule("CHAT_PHOTO_UPLOAD_FINISHED", p1, Data)
end