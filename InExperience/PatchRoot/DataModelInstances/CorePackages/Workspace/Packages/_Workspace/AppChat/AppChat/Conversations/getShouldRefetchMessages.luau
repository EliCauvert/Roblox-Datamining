local AppChat = script:FindFirstAncestor("AppChat")
local FFlagAppChatUseSignalsForConversationsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForConversations)
local GetUnixTimestampSecondsModule = require(AppChat.Utils.getUnixTimestampSeconds)

return function(p1): boolean
	-- upvalues: FFlagAppChatUseSignalsForConversationsModule (copy), GetUnixTimestampSecondsModule (copy)
	if not p1.existing then
		return false
	end
	if FFlagAppChatUseSignalsForConversationsModule then
		local UnixTimestampSecondsModule: number = GetUnixTimestampSecondsModule(p1.existing.lastUpdated)
		local UnixTimestampSecondsModule1: number = GetUnixTimestampSecondsModule(p1.new.lastUpdated)
		
		if UnixTimestampSecondsModule ~= nil and UnixTimestampSecondsModule1 ~= nil and math.floor(UnixTimestampSecondsModule) < math.floor(UnixTimestampSecondsModule1) then
			return true
		end
	elseif p1.new.lastUpdated and p1.existing.lastUpdated and math.floor((p1.existing.lastUpdated:GetUnixTimestamp())) < math.floor((p1.new.lastUpdated:GetUnixTimestamp())) then
		return true
	end
	return p1.new.hasUnreadMessages and not p1.existing.hasUnreadMessages or false
end