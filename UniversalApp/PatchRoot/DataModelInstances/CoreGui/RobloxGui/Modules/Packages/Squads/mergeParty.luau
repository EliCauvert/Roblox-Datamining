local TypedTutilsModule = require(script:FindFirstAncestor("Squads").Parent.TypedTutils.TypedTutils)

local function _(p1): boolean
	return p1.deletedAtTime ~= nil and p1.deletedAtTime ~= ""
end

local function sortedKeys(Invitees, Callback)
	local List = {}
	local Invitees1 = Invitees or {}
	for _, value in Invitees1 do
		table.insert(List, Callback(value))
	end
	table.sort(List)
	
	return List
end

local function memberKey(p1): string
	return (tostring(p1.userId))
end

local function inviteeKey(p1): string
	return tostring(p1.userId) .. tostring(p1.invitedAtTimestampMs)
end

local _ = function(p1, p2)
	-- upvalues: TypedTutilsModule (copy), sortedKeys (copy), memberKey (copy)
	return TypedTutilsModule.shallowEqual(sortedKeys(p1, memberKey), (sortedKeys(p2, memberKey)))
end

local _ = function(p1, p2)
	-- upvalues: TypedTutilsModule (copy), sortedKeys (copy), inviteeKey (copy)
	return TypedTutilsModule.shallowEqual(sortedKeys(p1, inviteeKey), (sortedKeys(p2, inviteeKey)))
end

local _ = function(p1, p2): boolean
	return p1 == nil == (p2 == nil) and (p1 == nil or p1.canSeeRegroupPromptToast == p2.canSeeRegroupPromptToast and p1.canSeeRegroupJoinButton == p2.canSeeRegroupJoinButton)
end

local function identicalMembers(Members, Members1): boolean
	if #(Members or {}) ~= #(Members1 or {}) then
		return false
	end
	local Members2 = Members or {}
	for i, value in Members2 do
		local Member = Members1[i]
		
		if value.userId ~= Member.userId or value.partyVoiceEligible ~= Member.partyVoiceEligible then
			return false
		end
	end
	return true
end

local function identicalInvitees(Invitees, Invitees1): boolean
	if #(Invitees or {}) ~= #(Invitees1 or {}) then
		return false
	end
	local Invitees2 = Invitees or {}
	for i, value in Invitees2 do
		local Invitee = Invitees1[i]
		
		if value.userId ~= Invitee.userId or value.invitedAtTimestampMs ~= Invitee.invitedAtTimestampMs then
			return false
		end
	end
	return true
end

local function shareUnchanged(p1, Tbl)
	-- upvalues: identicalMembers (copy), identicalInvitees (copy)
	local Copy = table.clone(Tbl)
	
	if identicalMembers(p1.members, Tbl.members) then
		Copy.members = p1.members
	end
	if identicalInvitees(p1.invitees, Tbl.invitees) then
		Copy.invitees = p1.invitees
	end
	local SelfPermissions = p1.selfPermissions
	local SelfPermissions1 = Tbl.selfPermissions
	
	if SelfPermissions == nil == (SelfPermissions1 == nil) and (SelfPermissions == nil or SelfPermissions.canSeeRegroupPromptToast == SelfPermissions1.canSeeRegroupPromptToast and SelfPermissions.canSeeRegroupJoinButton == SelfPermissions1.canSeeRegroupJoinButton) then
		Copy.selfPermissions = p1.selfPermissions
	end
	return Copy
end

return function(p1, p2)
	-- upvalues: shareUnchanged (copy), TypedTutilsModule (copy), sortedKeys (copy), memberKey (copy), inviteeKey (copy)
	if p1 == nil or p1.squadId ~= p2.squadId then
		local IsNotDeletedAtTimeMatch: boolean = p2.deletedAtTime ~= nil and p2.deletedAtTime ~= ""
		
		return if IsNotDeletedAtTimeMatch then p1 elseif p1 == nil or p1.parentChannelId ~= p2.parentChannelId then p2 elseif p1.createdAtTime < p2.createdAtTime then p2 else p1
	end
	if p2.deletedAtTime ~= nil and p2.deletedAtTime ~= "" then
		return nil
	end
	local UpdatedAtTime = p1.updatedAtTime
	local UpdatedAtTime1 = p2.updatedAtTime
	
	if UpdatedAtTime < UpdatedAtTime1 then
		return (shareUnchanged(p1, p2))
	end
	repeat
		if UpdatedAtTime ~= UpdatedAtTime1 then break end
		if p1.parentChannelId ~= p2.parentChannelId then
			return (shareUnchanged(p1, p2))
		end
		if TypedTutilsModule.shallowEqual(sortedKeys(p1.members, memberKey), (sortedKeys(p2.members, memberKey))) and TypedTutilsModule.shallowEqual(sortedKeys(p1.invitees, inviteeKey), (sortedKeys(p2.invitees, inviteeKey))) then
			local SelfPermissions = p1.selfPermissions
			local SelfPermissions1 = p2.selfPermissions
			
			if SelfPermissions == nil == (SelfPermissions1 == nil) and (SelfPermissions == nil or SelfPermissions.canSeeRegroupPromptToast == SelfPermissions1.canSeeRegroupPromptToast and SelfPermissions.canSeeRegroupJoinButton == SelfPermissions1.canSeeRegroupJoinButton) then continue end
		end
		return (shareUnchanged(p1, p2))
	until true
	return p1
end