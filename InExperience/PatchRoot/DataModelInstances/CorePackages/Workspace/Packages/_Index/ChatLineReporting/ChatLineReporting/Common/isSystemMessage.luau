-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local ConstantsModule = require(ChatLineReporting.Common.Constants)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableGlobalChatAbuseReporting = SharedFlagsModule.FFlagEnableGlobalChatAbuseReporting
local FFlagAbuseReportAttributedRBXSystemMessages = SharedFlagsModule.FFlagAbuseReportAttributedRBXSystemMessages

function isSystemMessage(p1): boolean
	-- upvalues: FFlagAbuseReportAttributedRBXSystemMessages (copy), FFlagEnableGlobalChatAbuseReporting (copy), ConstantsModule (copy)
	return not FFlagAbuseReportAttributedRBXSystemMessages and (not FFlagEnableGlobalChatAbuseReporting or p1.textChannel) and p1.textChannel.Name == ConstantsModule.ChannelTypes.System or (not p1.userId or p1.userId == "0")
end

return isSystemMessage