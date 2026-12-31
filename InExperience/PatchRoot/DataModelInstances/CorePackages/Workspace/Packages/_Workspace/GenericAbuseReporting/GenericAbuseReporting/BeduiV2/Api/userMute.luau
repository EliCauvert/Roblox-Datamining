local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local ChatMuteModule = require(Parent.ChatMute)
local FFlagAbuseReportVoiceMute = require(Parent.SharedFlags).FFlagAbuseReportVoiceMute

local function _(p1, p2)
	-- upvalues: FFlagAbuseReportVoiceMute (copy)
	if not FFlagAbuseReportVoiceMute or not p2 then return end
	local Participants = p2.participants
	
	if not Participants then return end
	local Participant = Participants[tostring(p1)]
	
	if Participant and not Participant.isMutedLocally then
		p2:ToggleMutePlayer(p1, "igm-report-v2")
	end
end

function muteUser(UserId, Player, p1): boolean
	-- upvalues: ChatMuteModule (copy), FFlagAbuseReportVoiceMute (copy)
	if not UserId or not Player then
		return false
	end
	if UserId == Player.UserId then
		return false
	end
	ChatMuteModule.mutePlayer({ userId = tostring(UserId) })
	
	if FFlagAbuseReportVoiceMute and FFlagAbuseReportVoiceMute and p1 then
		local Participants = p1.participants
		
		if Participants then
			local Participant = Participants[tostring(UserId)]
			
			if Participant and not Participant.isMutedLocally then
				p1:ToggleMutePlayer(UserId, "igm-report-v2")
			end
		end
	end
	return true
end

function isUserMuted(p1)
	-- upvalues: ChatMuteModule (copy)
	return if p1 then ChatMuteModule.isUserIdMuted((tostring(p1))) else false
end

return { isUserMuted = isUserMuted, muteUser = muteUser }