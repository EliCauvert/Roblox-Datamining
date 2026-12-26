-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("SessionizationUtil").Parent
local SessionService = game:GetService("SessionService")
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local Module = {}
Module.__index = Module

function Module.new(Level, SessionId, TagName, CreationTimestamp, p1)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.level = Level
	Meta.sessionId = SessionId
	Meta.tagName = TagName
	Meta.creationTimestamp = CreationTimestamp
	Meta.metadata = p1 or {}
	
	return Meta
end

function Module:__tostring(): string
	local Count = 0
	
	for _ in pairs(self.metadata) do
		Count += 1
	end
	return string.format("SessionInfo{level=%s, sessionId=%s, tagName=%s, creationTimestamp=%s, metadata_count=%d}", tostring(self.level), tostring(self.sessionId), tostring(self.tagName), tostring(self.creationTimestamp), Count)
end

function Module.getSessionByLevel(Level)
	-- upvalues: SessionType (copy), SessionService (copy), Module (copy)
	local StructuralIdentifierEntry = SessionType.StructuralIdentifier[Level]
	local RootSID = nil
	local SessionTag = nil
	
	if Level == SessionType.StructuralIdentifier.Level0 then
		RootSID = SessionService:GetRootSID()
		SessionTag = nil
	elseif StructuralIdentifierEntry then
		if SessionService:SessionExists(StructuralIdentifierEntry) then
			RootSID = SessionService:GetSessionID(StructuralIdentifierEntry)
			SessionTag = SessionService:GetSessionTag(StructuralIdentifierEntry)
		else
			RootSID = nil
			SessionTag = nil
		end
	else
		RootSID = nil
		SessionTag = nil
	end
	return Module.new(Level, RootSID, SessionTag, nil, {})
end

return Module