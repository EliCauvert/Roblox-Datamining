local _ = script:FindFirstAncestor("Squads").Parent

local function formatMembers(Members)
	if type(Members) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, member in Members do
		if type(member) ~= "table" or type(member.userId) ~= "number" then
			return nil
		end
		if member.partyVoiceEligible ~= nil and type(member.partyVoiceEligible) ~= "boolean" then
			return nil
		end
		table.insert(List, {
			userId = member.userId,
			partyVoiceEligible = member.partyVoiceEligible
		})
	end
	return List
end

local function formatInvitees(Invitees)
	if type(Invitees) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, invitee in Invitees do
		if type(invitee) ~= "table" or type(invitee.userId) ~= "number" or type(invitee.invitedAtTimestampMs) ~= "number" then
			return nil
		end
		table.insert(List, {
			userId = invitee.userId,
			invitedAtTimestampMs = invitee.invitedAtTimestampMs
		})
	end
	return List
end

local function formatPermissions(SelfPermissions)
	if SelfPermissions == nil then
		return nil, true
	elseif type(SelfPermissions) == "table" and type(SelfPermissions.canSeeRegroupPromptToast) == "boolean" and type(SelfPermissions.canSeeRegroupJoinButton) == "boolean" then
		return {
			canSeeRegroupPromptToast = SelfPermissions.canSeeRegroupPromptToast,
			canSeeRegroupJoinButton = SelfPermissions.canSeeRegroupJoinButton
		}, true
	else
		return nil, false
	end
end

return function(p1)
	-- upvalues: formatMembers (copy), formatInvitees (copy), formatPermissions (copy)
	if type(p1) ~= "table" then
		return nil
	end
	local GroupUpId = p1.groupUpId or p1.squadId
	local FormatMembersResult = formatMembers(p1.members)
	local FormatInviteesResult = formatInvitees(p1.invitees)
	local FormatPermissionsResult, FormatPermissionsResult2 = formatPermissions(p1.selfPermissions)
	
	if type(GroupUpId) == "string" and type(p1.createdAtTime) == "string" and type(p1.updatedAtTime) == "string" and type(p1.initiatorId) == "number" and type(p1.parentChannelId) == "string" and (p1.deletedAtTime == nil or type(p1.deletedAtTime) == "string") and (FormatMembersResult ~= nil and FormatInviteesResult ~= nil and FormatPermissionsResult2) then
		return {
			squadId = GroupUpId,
			initiatorId = p1.initiatorId,
			createdAtTime = p1.createdAtTime,
			updatedAtTime = p1.updatedAtTime,
			deletedAtTime = p1.deletedAtTime,
			parentChannelId = p1.parentChannelId,
			members = FormatMembersResult,
			invitees = FormatInviteesResult,
			selfPermissions = FormatPermissionsResult
		}
	else
		return nil
	end
end