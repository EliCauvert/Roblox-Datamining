-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.DataHydration.CreatorAgentChat)
local _ = require(Parent.Signals)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)

return {
	PENDING_USER_MESSAGE_ID_SUFFIX = ":pending",
	getResourceAttachmentUri = function(p1)
		return if p1.type == "resource_link" then p1.uri else p1.resource.uri
	end,
	hasEmbeddedResourceAttachment = function(List): boolean
		-- upvalues: FFlagBuildChatAttachTextFilesModule (copy)
		for _, Value in List do
			if Value.type == "resource" and (not FFlagBuildChatAttachTextFilesModule or Value.loadStatus == nil) then
				return true
			end
		end
		return false
	end,
	hasPendingResourceAttachment = function(List): boolean
		for _, Value in List do
			if Value.type == "resource" and Value.loadStatus ~= nil then
				return true
			end
		end
		return false
	end,
	isRetryablePickedImageError = function(p1): boolean
		return p1 == "UploadFailed" or p1 == "ModerationTimedOut"
	end,
	makeAssistantTurnAnchorKey = function(p1, p2)
		local p3 = p1 or "project"
		
		return if p2 == nil then nil else `turn:{p3}:sequence:{p2}`
	end
}