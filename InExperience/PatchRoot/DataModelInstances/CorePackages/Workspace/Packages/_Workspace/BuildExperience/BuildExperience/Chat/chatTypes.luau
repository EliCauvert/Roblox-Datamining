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
		for _, value in List do
			if value.type == "resource" and (not FFlagBuildChatAttachTextFilesModule or value.loadStatus == nil) then
				return true
			end
		end
		return false
	end,
	hasPendingResourceAttachment = function(List): boolean
		for _, value in List do
			if value.type == "resource" and value.loadStatus ~= nil then
				return true
			end
		end
		return false
	end,
	isRetryablePickedImageError = function(p1): boolean
		return p1 == "UploadFailed" or p1 == "ModerationTimedOut"
	end,
	makeAssistantTurnAnchorKey = function(p1, p2)
		local P4 = p1 or "project"
		
		return if p2 == nil then nil else `turn:{P4}:sequence:{p2}`
	end
}