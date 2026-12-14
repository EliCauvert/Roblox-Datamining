local Parent = script:FindFirstAncestor("BuildExperience").Parent
local _ = require(Parent.DataHydration.CreatorAgentChat)
local _ = require(Parent.Signals)

return {
	PENDING_USER_MESSAGE_ID_SUFFIX = ":pending",
	getResourceAttachmentUri = function(p1)
		return if p1.type == "resource_link" then p1.uri else p1.resource.uri
	end,
	hasEmbeddedResourceAttachment = function(List): boolean
		for _, value in List do
			if value.type == "resource" then
				return true
			end
		end
		return false
	end,
	makeAssistantTurnAnchorKey = function(p1, p2)
		local P2 = p1 or "project"
		
		return if p2 == nil then nil else `turn:{P2}:sequence:{p2}`
	end
}