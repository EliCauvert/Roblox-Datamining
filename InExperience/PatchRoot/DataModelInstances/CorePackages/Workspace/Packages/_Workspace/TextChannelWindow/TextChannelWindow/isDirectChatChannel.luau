-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("TextChannelWindow").Parent.SharedFlags)
local FFlagExpChatWhisperSetDirectChatRequester = SharedFlagsModule.FFlagExpChatWhisperSetDirectChatRequester
local FFlagExpChatIgnoreWhisperNameForDirectChat = SharedFlagsModule.FFlagExpChatIgnoreWhisperNameForDirectChat

return function(p1): boolean
	-- upvalues: FFlagExpChatWhisperSetDirectChatRequester (copy), FFlagExpChatIgnoreWhisperNameForDirectChat (copy)
	return (not FFlagExpChatWhisperSetDirectChatRequester or not FFlagExpChatIgnoreWhisperNameForDirectChat) and string.sub(p1.Name, 1, 10) == "RBXWhisper" or p1.DirectChatRequester ~= nil
end