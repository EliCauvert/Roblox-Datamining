-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local GetMessageSentDateTimeModule = require(AppChat.Utils.getMessageSentDateTime)
local GetUnixTimestampSecondsModule = require(AppChat.Utils.getUnixTimestampSeconds)

return function(p1)
	-- upvalues: GetUnixTimestampSecondsModule (copy), GetMessageSentDateTimeModule (copy)
	return GetUnixTimestampSecondsModule(GetMessageSentDateTimeModule(p1))
end