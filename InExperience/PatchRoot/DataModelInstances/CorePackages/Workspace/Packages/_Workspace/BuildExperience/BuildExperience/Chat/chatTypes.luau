local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.DataHydration.CreatorAgentChat)
local _ = require(Parent.Signals)
local FFlagBuildChatAttachTextFilesModule = require(BuildExperience.Flags.FFlagBuildChatAttachTextFiles)
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)

local function _(p1, p2)
	-- upvalues: FFlagBuildExperienceUseBuildUIModule (copy), Parent (copy)
	if FFlagBuildExperienceUseBuildUIModule then
		local ChatType = nil
		
		return function(...)
			-- upvalues: ChatType (ref), Parent (upval), p2 (copy)
			if ChatType == nil then
				ChatType = require(Parent.BuildUI).ChatCore.chatTypes[p2]
			end
			return ChatType(...)
		end
	else
		return p1
	end
end

local function isRetryablePickedImageError(p1): boolean
	return p1 == "UploadFailed" or p1 == "ModerationTimedOut"
end

local function getResourceAttachmentUri(p1)
	return if p1.type == "resource_link" then p1.uri else p1.resource.uri
end

local function hasEmbeddedResourceAttachment(List): boolean
	-- upvalues: FFlagBuildChatAttachTextFilesModule (copy)
	for _, value in List do
		if value.type == "resource" and (not FFlagBuildChatAttachTextFilesModule or value.loadStatus == nil) then
			return true
		end
	end
	return false
end

local function hasPendingResourceAttachment(List): boolean
	for _, value in List do
		if value.type == "resource" and value.loadStatus ~= nil then
			return true
		end
	end
	return false
end

local function makeAssistantTurnAnchorKey(p1, p2)
	local P6 = p1 or "project"
	
	return if p2 == nil then nil else `turn:{P6}:sequence:{p2}`
end

local ChatTypesModule = { PENDING_USER_MESSAGE_ID_SUFFIX = ":pending" }

if FFlagBuildExperienceUseBuildUIModule then
	local ChatType = nil
	local v1 = "getResourceAttachmentUri"
	
	local function GetResourceAttachmentUri(...)
		-- upvalues: ChatType (ref), Parent (copy), v1 (copy)
		if ChatType == nil then
			ChatType = require(Parent.BuildUI).ChatCore.chatTypes[v1]
		end
		return ChatType(...)
	end
else
	local GetResourceAttachmentUri = getResourceAttachmentUri
end
ChatTypesModule.getResourceAttachmentUri = GetResourceAttachmentUri

if FFlagBuildChatAttachTextFilesModule then
	if FFlagBuildExperienceUseBuildUIModule then
		local ChatType1 = nil
		local v2 = "hasEmbeddedResourceAttachment"
		
		local function HasEmbeddedResourceAttachment(...)
			-- upvalues: ChatType1 (ref), Parent (copy), v2 (copy)
			if ChatType1 == nil then
				ChatType1 = require(Parent.BuildUI).ChatCore.chatTypes[v2]
			end
			return ChatType1(...)
		end
	else
		local HasEmbeddedResourceAttachment = hasEmbeddedResourceAttachment
	end
else
	local HasEmbeddedResourceAttachment = hasEmbeddedResourceAttachment
end
ChatTypesModule.hasEmbeddedResourceAttachment = HasEmbeddedResourceAttachment

if FFlagBuildExperienceUseBuildUIModule then
	local ChatType2 = nil
	local v3 = "hasPendingResourceAttachment"
	
	local function HasPendingResourceAttachment(...)
		-- upvalues: ChatType2 (ref), Parent (copy), v3 (copy)
		if ChatType2 == nil then
			ChatType2 = require(Parent.BuildUI).ChatCore.chatTypes[v3]
		end
		return ChatType2(...)
	end
else
	local HasPendingResourceAttachment = hasPendingResourceAttachment
end
ChatTypesModule.hasPendingResourceAttachment = HasPendingResourceAttachment
ChatTypesModule.isRetryablePickedImageError = isRetryablePickedImageError

if FFlagBuildExperienceUseBuildUIModule then
	local ChatType3 = nil
	local v4 = "makeAssistantTurnAnchorKey"
	
	local function MakeAssistantTurnAnchorKey(...)
		-- upvalues: ChatType3 (ref), Parent (copy), v4 (copy)
		if ChatType3 == nil then
			ChatType3 = require(Parent.BuildUI).ChatCore.chatTypes[v4]
		end
		return ChatType3(...)
	end
else
	local MakeAssistantTurnAnchorKey = makeAssistantTurnAnchorKey
end
ChatTypesModule.makeAssistantTurnAnchorKey = MakeAssistantTurnAnchorKey

return ChatTypesModule